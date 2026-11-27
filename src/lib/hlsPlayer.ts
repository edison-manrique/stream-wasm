import { HlsWasmEngine } from './hlsWasm';
import {
  parseHlsManifest,
  type HlsByteRange,
  type HlsKeyInfo,
  type HlsSegment,
  type ParsedHlsManifest,
} from './m3uParser';
import { formatStreamCodecLabel, looksLikeMpegTs, resolveCmafCodecString } from './mp4Inspect';
import type { ChannelMediaType, HlsQualityLevel, PlaybackStatus, PlayerTelemetry } from '../types/iptv';

export interface HlsPlayerCallbacks {
  onStatus: (status: PlaybackStatus, errorMessage?: string, sourceUrl?: string) => void;
  onLevels: (levels: HlsQualityLevel[], activeIndex: number) => void;
  onTelemetry: (telemetry: PlayerTelemetry) => void;
  onLiveState: (isLive: boolean, atLiveEdge: boolean) => void;
}

export function toProxiedUrl(url: string): string {
  if (url.startsWith('/') || url.startsWith('blob:') || url.startsWith('data:')) {
    return url;
  }
  return `/api/proxy?url=${encodeURIComponent(url)}`;
}

async function fetchWithCorsFallback(
  url: string,
  signal: AbortSignal,
  preferProxy: boolean,
  timeoutMs = 10000,
  byteRange?: HlsByteRange,
): Promise<{ response: Response; usedProxy: boolean }> {
  const timeoutCtrl = new AbortController();
  const timer = setTimeout(() => timeoutCtrl.abort(), timeoutMs);
  const onParentAbort = () => timeoutCtrl.abort();
  signal.addEventListener('abort', onParentAbort, { once: true });

  const headers: Record<string, string> = {};
  if (byteRange && byteRange.length > 0) {
    const start = byteRange.offset ?? 0;
    const end = start + byteRange.length - 1;
    headers['Range'] = `bytes=${start}-${end}`;
  }

  try {
    if (url.startsWith('/') || url.startsWith('blob:')) {
      const response = await fetch(url, { signal: timeoutCtrl.signal, headers });
      if (!response.ok) {
        throw new Error(`Señal no disponible (HTTP ${response.status})`);
      }
      return { response, usedProxy: false };
    }

    let lastStatus = 0;
    if (!preferProxy) {
      try {
        const response = await fetch(url, { signal: timeoutCtrl.signal, mode: 'cors', headers });
        if (response.ok) return { response, usedProxy: false };
        lastStatus = response.status;
      } catch {
        // Fall through to backend CORS proxy
      }
    }

    if (signal.aborted) {
      throw new DOMException('Aborted', 'AbortError');
    }

    try {
      const proxied = await fetch(toProxiedUrl(url), { signal: timeoutCtrl.signal, headers });
      if (proxied.ok) {
        return { response: proxied, usedProxy: true };
      }
      lastStatus = proxied.status;
    } catch {
      // Static hosts without /api/proxy fall through cleanly
    }

    throw new Error(
      lastStatus > 0
        ? `Bloqueo CORS, GeoIP o HTTP ${lastStatus}`
        : 'Bloqueo CORS, GeoIP o tiempo de espera agotado',
    );
  } finally {
    clearTimeout(timer);
    signal.removeEventListener('abort', onParentAbort);
  }
}

function sliceByteRangeIfFullResponse(
  bytes: Uint8Array,
  status: number,
  byteRange?: HlsByteRange,
): Uint8Array {
  if (!byteRange || status === 206) return bytes;
  const start = byteRange.offset ?? 0;
  const end = Math.min(bytes.byteLength, start + byteRange.length);
  if (start >= bytes.byteLength) return bytes;
  return bytes.subarray(start, end);
}

function parseHlsIv(ivHex: string | undefined, sequence: number): Uint8Array<ArrayBuffer> {
  const iv = new Uint8Array(16);
  if (ivHex) {
    const clean = ivHex.replace(/^0x/i, '').padStart(32, '0').slice(-32);
    for (let i = 0; i < 16; i++) {
      iv[i] = parseInt(clean.slice(i * 2, i * 2 + 2), 16) || 0;
    }
    return iv;
  }
  const view = new DataView(iv.buffer);
  view.setUint32(12, sequence >>> 0, false);
  return iv;
}

export class IntegratedHlsPlayer {
  private video: HTMLVideoElement;
  private callbacks: HlsPlayerCallbacks;
  private wasmEngine: HlsWasmEngine | null = null;
  private abortController: AbortController | null = null;
  private mediaSource: MediaSource | null = null;
  private sourceBuffer: SourceBuffer | null = null;
  private objectUrl: string | null = null;
  private pollTimer: number | null = null;
  private bufferPumpTimer: number | null = null;

  private masterUrl = '';
  private mediaUrl = '';
  private levels: HlsQualityLevel[] = [];
  private activeLevelIndex = -1;
  private preferProxy = false;
  private isLiveStream = true;
  private destroyed = false;
  private streamGen = 0;

  private appendedSequences = new Set<number>();
  private pendingSegments: HlsSegment[] = [];
  private lastInitUri: string | null = null;
  private lastInitCodecString = '';
  private currentCodecString = '';
  private appendChain: Promise<void> = Promise.resolve();
  private aesKeyCache = new Map<string, CryptoKey>();
  private hasSeekedInitial = false;
  private pendingResumeTime: number | null = null;
  private totalWasmPackets = 0;
  private totalWasmKeyframes = 0;
  private radioFallbackHandler: (() => void) | null = null;
  private videoErrorHandler: (() => void) | null = null;

  constructor(video: HTMLVideoElement, callbacks: HlsPlayerCallbacks) {
    this.video = video;
    this.callbacks = callbacks;
  }

  private async ensureWasm(): Promise<HlsWasmEngine> {
    if (!this.wasmEngine) {
      this.wasmEngine = await HlsWasmEngine.create();
    }
    return this.wasmEngine;
  }

  getWasmEngine(): HlsWasmEngine | null {
    return this.wasmEngine;
  }

  private isStale(gen: number, signal?: AbortSignal): boolean {
    return this.destroyed || gen !== this.streamGen || Boolean(signal?.aborted);
  }

  private emitStatus(status: PlaybackStatus, errorMessage?: string): void {
    this.callbacks.onStatus(status, errorMessage, this.masterUrl);
  }

  async load(streamUrl: string, mediaType: ChannelMediaType = 'tv'): Promise<void> {
    this.teardownPlayback();
    if (this.destroyed) return;

    const gen = this.streamGen;
    this.masterUrl = streamUrl;
    this.mediaUrl = streamUrl;
    this.levels = [];
    this.activeLevelIndex = -1;
    this.preferProxy = false;
    this.hasSeekedInitial = false;
    this.pendingResumeTime = null;
    this.totalWasmPackets = 0;
    this.totalWasmKeyframes = 0;

    this.abortController = new AbortController();
    const signal = this.abortController.signal;

    this.emitStatus('loading');
    this.callbacks.onLevels([], -1);

    const cleanPath = streamUrl.split('?')[0].toLowerCase();
    const isHlsPlaylist = cleanPath.endsWith('.m3u8') || cleanPath.includes('.m3u8');

    // Direct Audio Radio (Icecast / Shoutcast / MP3 / AAC / OGG)
    if (mediaType === 'radio' && !isHlsPlaylist) {
      await this.loadDirectRadioStream(streamUrl, signal, gen);
      return;
    }

    // Direct non-HLS video check
    if (cleanPath.endsWith('.mp4') || cleanPath.endsWith('.webm')) {
      this.attachVideoErrorListener(signal, gen, 'El flujo de video directo no responde.');
      this.video.src = streamUrl;
      this.callbacks.onLiveState(false, false);
      this.callbacks.onTelemetry({
        engineMode: 'direct',
        videoCodec: 'MP4/WebM Directo',
        resolution: 'Auto',
        bitrateKbps: 0,
        bufferSeconds: 0,
        wasmPackets: 0,
        wasmKeyframes: 0,
        isAudioOnly: false,
      });
      await this.tryPlay(signal, gen);
      return;
    }

    try {
      await this.ensureWasm();
      if (this.isStale(gen, signal)) return;

      const { response, usedProxy } = await fetchWithCorsFallback(streamUrl, signal, false);
      if (this.isStale(gen, signal)) return;
      this.preferProxy = usedProxy;
      const contentType = (response.headers.get('content-type') || '').toLowerCase();

      // Si el servidor responde directamente con un stream de audio continuo
      if (contentType.startsWith('audio/') && !contentType.includes('mpegurl')) {
        await this.loadDirectRadioStream(streamUrl, signal, gen);
        return;
      }

      const manifestText = await response.text();
      if (this.isStale(gen, signal)) return;

      if (!manifestText.includes('#EXTM3U')) {
        if (mediaType === 'radio') {
          await this.loadDirectRadioStream(streamUrl, signal, gen);
          return;
        }
        this.attachVideoErrorListener(signal, gen, 'La URL no devolvió una señal de video válida.');
        this.video.src = usedProxy ? toProxiedUrl(streamUrl) : streamUrl;
        await this.tryPlay(signal, gen);
        return;
      }

      const parsed = parseHlsManifest(manifestText, streamUrl);
      if (parsed.isMaster && parsed.levels.length > 0) {
        this.levels = parsed.levels;
        const preferredIdx = this.pickInitialLevelIndex(parsed.levels);
        this.activeLevelIndex = preferredIdx;
        this.callbacks.onLevels(this.levels, preferredIdx);
        this.mediaUrl = this.levels[preferredIdx].url;
        await this.startMediaPlaylist(this.mediaUrl, signal, gen);
      } else {
        await this.startMediaPlaylist(streamUrl, signal, gen, parsed);
      }
    } catch (err) {
      if (this.isStale(gen, signal)) return;

      if (mediaType === 'radio') {
        await this.loadDirectRadioStream(streamUrl, signal, gen);
        return;
      }

      const msg = err instanceof Error ? err.message : 'Bloqueo CORS, GeoIP o señal caída';
      const isStaticHost =
        typeof window !== 'undefined' && window.location.hostname.endsWith('github.io');
      const isHttpFailure = /HTTP\s+[45]\d\d/.test(msg);

      if (
        isStaticHost &&
        !isHttpFailure &&
        this.video.canPlayType('application/vnd.apple.mpegurl')
      ) {
        this.attachVideoErrorListener(signal, gen, 'Bloqueo CORS, GeoIP o señal HLS inaccesible.');
        this.video.src = this.preferProxy ? toProxiedUrl(streamUrl) : streamUrl;
        this.callbacks.onTelemetry({
          engineMode: 'native',
          videoCodec: 'HLS Nativo',
          resolution: 'Auto',
          bitrateKbps: 0,
          bufferSeconds: 0,
          wasmPackets: 0,
          wasmKeyframes: 0,
          isAudioOnly: false,
        });
        await this.tryPlay(signal, gen);
        return;
      }

      this.emitStatus('error', msg);
    }
  }

  private attachVideoErrorListener(signal: AbortSignal, gen: number, fallbackMessage: string): void {
    if (this.videoErrorHandler) {
      this.video.removeEventListener('error', this.videoErrorHandler);
      this.videoErrorHandler = null;
    }
    const handler = () => {
      if (this.isStale(gen, signal)) return;
      this.abortController?.abort();
      this.clearTimers();
      this.pendingSegments = [];
      const mediaErr = this.video.error;
      const detail =
        mediaErr?.code === MediaError.MEDIA_ERR_DECODE
          ? 'Error de decodificación de video/audio en el flujo'
          : mediaErr?.code === MediaError.MEDIA_ERR_SRC_NOT_SUPPORTED
            ? 'Formato o códec no soportado por el navegador'
            : fallbackMessage;
      this.emitStatus('error', detail);
    };
    this.videoErrorHandler = handler;
    this.video.addEventListener('error', handler);
  }

  private async loadDirectRadioStream(
    streamUrl: string,
    signal: AbortSignal,
    gen: number,
  ): Promise<void> {
    if (this.isStale(gen, signal)) return;
    await this.ensureWasm().catch(() => null);
    if (this.isStale(gen, signal)) return;

    this.isLiveStream = true;
    this.callbacks.onLiveState(true, true);

    const ext = streamUrl.split('?')[0].split('.').pop()?.toUpperCase() || 'STREAM';
    const codecLabel = ext === 'AAC' || streamUrl.includes('aac') ? 'AAC Audio' : 'MP3 / Icecast';

    this.callbacks.onTelemetry({
      engineMode: 'radio-audio',
      videoCodec: codecLabel,
      resolution: 'Solo audio',
      bitrateKbps: 128,
      bufferSeconds: 0,
      wasmPackets: 0,
      wasmKeyframes: 0,
      isAudioOnly: true,
    });

    const isExternal = !streamUrl.startsWith('/') && !streamUrl.startsWith('blob:');
    const isStaticHost =
      typeof window !== 'undefined' && window.location.hostname.endsWith('github.io');
    const useProxyFirst = isExternal && !isStaticHost;
    let triedFallback = !isExternal;

    const onRadioError = () => {
      if (this.isStale(gen, signal)) return;
      if (!triedFallback) {
        triedFallback = true;
        this.video.src = useProxyFirst ? streamUrl : toProxiedUrl(streamUrl);
        void this.tryPlay(signal, gen);
      } else {
        this.emitStatus('error', 'No se pudo conectar con la emisora de radio.');
      }
    };

    this.radioFallbackHandler = onRadioError;
    this.video.addEventListener('error', onRadioError);
    this.video.src = useProxyFirst ? toProxiedUrl(streamUrl) : streamUrl;
    await this.tryPlay(signal, gen);
  }

  async setQualityLevel(levelIndex: number): Promise<void> {
    if (!this.levels.length || levelIndex < 0 || levelIndex >= this.levels.length) return;
    if (levelIndex === this.activeLevelIndex) return;

    const currentTime = this.video.currentTime;
    this.activeLevelIndex = levelIndex;
    this.callbacks.onLevels(this.levels, levelIndex);

    this.streamGen++;
    const gen = this.streamGen;
    this.abortController?.abort();
    this.abortController = new AbortController();
    const signal = this.abortController.signal;

    this.clearTimers();
    this.appendedSequences.clear();
    this.pendingSegments = [];
    this.lastInitUri = null;
    this.lastInitCodecString = '';
    this.currentCodecString = '';
    this.appendChain = Promise.resolve();
    this.hasSeekedInitial = false;
    this.pendingResumeTime = !this.isLiveStream && currentTime > 0 ? currentTime : null;
    this.wasmEngine?.reset();
    this.teardownMseOnly();
    if (this.video.error) {
      this.video.removeAttribute('src');
      this.video.load();
    }

    this.mediaUrl = this.levels[levelIndex].url;
    this.emitStatus('loading');
    try {
      await this.startMediaPlaylist(this.mediaUrl, signal, gen, undefined, currentTime);
    } catch (err) {
      if (!this.isStale(gen, signal)) {
        const msg = err instanceof Error ? err.message : 'Error al cambiar calidad';
        this.emitStatus('error', msg);
      }
    }
  }

  jumpToLiveEdge(): void {
    if (this.video.buffered.length > 0) {
      const end = this.video.buffered.end(this.video.buffered.length - 1);
      this.video.currentTime = Math.max(0, end - 0.5);
      this.callbacks.onLiveState(this.isLiveStream, true);
    }
  }

  private pickInitialLevelIndex(levels: HlsQualityLevel[]): number {
    if (levels.length === 1) return 0;
    const ideal = levels.findIndex((l) => l.bandwidth <= 3_500_000 && l.bandwidth >= 800_000);
    return ideal >= 0 ? ideal : Math.min(1, levels.length - 1);
  }

  private async startMediaPlaylist(
    playlistUrl: string,
    signal: AbortSignal,
    gen: number,
    preparsed?: ParsedHlsManifest,
    resumeAtTime?: number,
  ): Promise<void> {
    let manifest = preparsed;
    if (!manifest) {
      const { response } = await fetchWithCorsFallback(playlistUrl, signal, this.preferProxy);
      if (this.isStale(gen, signal)) return;
      const text = await response.text();
      if (this.isStale(gen, signal)) return;
      manifest = parseHlsManifest(text, playlistUrl);
    }

    if (manifest.segments.length === 0) {
      throw new Error('La lista HLS no contiene segmentos reproducibles');
    }

    this.isLiveStream = !manifest.isEndList;
    this.callbacks.onLiveState(this.isLiveStream, true);

    if (!('MediaSource' in window)) {
      if (this.video.canPlayType('application/vnd.apple.mpegurl')) {
        this.attachVideoErrorListener(signal, gen, 'Señal HLS no disponible.');
        this.video.src = this.preferProxy ? toProxiedUrl(playlistUrl) : playlistUrl;
        await this.tryPlay(signal, gen);
        return;
      }
      throw new Error('MediaSource Extensions no está disponible en este navegador');
    }

    if (!this.mediaSource || this.mediaSource.readyState !== 'open') {
      await this.initMediaSource(signal, gen);
      if (this.isStale(gen, signal)) return;
    }

    if (this.isLiveStream) {
      const startIdx = Math.max(0, manifest.segments.length - 2);
      for (let i = startIdx; i < manifest.segments.length; i++) {
        this.enqueueSegmentIfNew(manifest.segments[i]);
      }
      this.scheduleLivePoll(playlistUrl, manifest.targetDuration, signal, gen);
    } else {
      let startIdx = 0;
      if (resumeAtTime && resumeAtTime > 0) {
        let acc = 0;
        for (let i = 0; i < manifest.segments.length; i++) {
          if (acc + manifest.segments[i].duration >= resumeAtTime) {
            startIdx = i;
            break;
          }
          acc += manifest.segments[i].duration;
        }
      }
      for (let i = startIdx; i < manifest.segments.length; i++) {
        this.enqueueSegmentIfNew(manifest.segments[i]);
      }
    }

    this.pumpQueue(signal, gen);
    this.bufferPumpTimer = window.setInterval(() => {
      if (!this.isStale(gen, signal)) {
        this.pumpQueue(signal, gen);
        this.updateBufferTelemetry();
      }
    }, 450);
  }

  private enqueueSegmentIfNew(seg: HlsSegment): void {
    if (this.appendedSequences.has(seg.sequence)) return;
    if (this.pendingSegments.some((s) => s.sequence === seg.sequence)) return;
    this.pendingSegments.push(seg);
  }

  private scheduleLivePoll(
    playlistUrl: string,
    targetDuration: number,
    signal: AbortSignal,
    gen: number,
  ): void {
    const intervalMs = Math.max(2000, Math.min(6000, (targetDuration * 1000) / 2));
    let consecutiveFailures = 0;
    this.pollTimer = window.setInterval(async () => {
      if (this.isStale(gen, signal)) return;
      try {
        const { response } = await fetchWithCorsFallback(playlistUrl, signal, this.preferProxy);
        const text = await response.text();
        if (this.isStale(gen, signal)) return;
        consecutiveFailures = 0;
        const manifest = parseHlsManifest(text, playlistUrl);
        for (const seg of manifest.segments) {
          this.enqueueSegmentIfNew(seg);
        }
        this.pumpQueue(signal, gen);
      } catch (err) {
        consecutiveFailures++;
        if (
          consecutiveFailures >= 2 &&
          !this.isStale(gen, signal) &&
          this.video.buffered.length === 0
        ) {
          this.clearTimers();
          const msg = err instanceof Error ? err.message : 'Señal interrumpida';
          this.emitStatus('error', msg);
        }
      }
    }, intervalMs);
  }

  private initMediaSource(signal: AbortSignal, gen: number): Promise<void> {
    this.teardownMseOnly();
    this.attachVideoErrorListener(signal, gen, 'Error de reproducción en el flujo multimedia.');
    return new Promise((resolve, reject) => {
      if (this.isStale(gen, signal)) {
        reject(new DOMException('Aborted', 'AbortError'));
        return;
      }

      const ms = new MediaSource();
      const objUrl = URL.createObjectURL(ms);
      this.mediaSource = ms;
      this.objectUrl = objUrl;

      const onAbort = () => {
        ms.removeEventListener('sourceopen', onOpen);
        ms.removeEventListener('error', onError);
        reject(new DOMException('Aborted', 'AbortError'));
      };
      const onOpen = () => {
        signal.removeEventListener('abort', onAbort);
        ms.removeEventListener('error', onError);
        if (this.isStale(gen, signal) || this.mediaSource !== ms) {
          reject(new DOMException('Aborted', 'AbortError'));
          return;
        }
        resolve();
      };
      const onError = () => {
        signal.removeEventListener('abort', onAbort);
        ms.removeEventListener('sourceopen', onOpen);
        reject(new Error('No se pudo inicializar MediaSource'));
      };

      signal.addEventListener('abort', onAbort, { once: true });
      ms.addEventListener('sourceopen', onOpen, { once: true });
      ms.addEventListener('error', onError, { once: true });

      this.video.src = objUrl;
    });
  }

  private pumpQueue(signal: AbortSignal, gen: number): void {
    if (this.isStale(gen, signal)) return;
    if (this.video.error !== null) return;
    if (this.pendingSegments.length === 0) return;

    const bufferedAhead = this.getBufferedAhead();
    if (bufferedAhead > 14) return;

    const nextSeg = this.pendingSegments.shift()!;
    this.appendedSequences.add(nextSeg.sequence);

    this.appendChain = this.appendChain
      .then(async () => {
        if (this.isStale(gen, signal) || this.video.error !== null) return;
        await this.processAndAppendSegment(nextSeg, signal, gen);
        if (
          !this.isStale(gen, signal) &&
          this.video.error === null &&
          this.pendingSegments.length > 0 &&
          this.getBufferedAhead() < 12
        ) {
          this.pumpQueue(signal, gen);
        }
      })
      .catch((err) => {
        if (!this.isStale(gen, signal)) {
          this.clearTimers();
          const msg = err instanceof Error ? err.message : 'Error decodificando segmento';
          this.emitStatus('error', msg);
        }
      });
  }

  private async maybeDecryptSegment(
    bytes: Uint8Array,
    keyInfo: HlsKeyInfo | undefined,
    sequence: number,
    signal: AbortSignal,
    gen: number,
  ): Promise<Uint8Array> {
    if (!keyInfo || keyInfo.method === 'NONE') return bytes;
    if (keyInfo.method !== 'AES-128' || !keyInfo.uri) {
      throw new Error(`Señal protegida (${keyInfo.method}) no compatible`);
    }
    if (typeof crypto === 'undefined' || !crypto.subtle) {
      throw new Error('Descifrado AES-128 no disponible en este contexto');
    }

    let cryptoKey = this.aesKeyCache.get(keyInfo.uri);
    if (!cryptoKey) {
      const { response } = await fetchWithCorsFallback(keyInfo.uri, signal, this.preferProxy);
      if (this.isStale(gen, signal)) return bytes;
      const keyBuf = await response.arrayBuffer();
      if (keyBuf.byteLength !== 16) {
        throw new Error('Clave de cifrado AES-128 inválida');
      }
      cryptoKey = await crypto.subtle.importKey('raw', keyBuf, { name: 'AES-CBC' }, false, ['decrypt']);
      this.aesKeyCache.set(keyInfo.uri, cryptoKey);
    }

    const iv = parseHlsIv(keyInfo.iv, sequence);
    const cipherBuf =
      bytes.byteOffset === 0 && bytes.byteLength === bytes.buffer.byteLength
        ? (bytes as Uint8Array<ArrayBuffer>)
        : bytes.slice();
    const decrypted = await crypto.subtle.decrypt({ name: 'AES-CBC', iv }, cryptoKey, cipherBuf);
    return new Uint8Array(decrypted);
  }

  private async appendRemuxedTs(
    tsBytes: Uint8Array,
    segDuration: number,
    signal: AbortSignal,
    gen: number,
  ): Promise<void> {
    const engine = await this.ensureWasm();
    if (this.isStale(gen, signal)) return;

    const remuxed = engine.remuxTsSegment(tsBytes);
    if (!remuxed.hasOutput || !remuxed.mediaSegment) {
      return;
    }

    this.totalWasmPackets = remuxed.stats.processedPackets;
    this.totalWasmKeyframes = remuxed.stats.keyframeCount;

    const hasInitSegment = Boolean(remuxed.initSegment);
    await this.ensureSourceBuffer(remuxed.codecString, signal, gen, hasInitSegment);
    if (remuxed.initSegment) {
      await this.appendToBuffer(remuxed.initSegment, signal, gen);
    }
    await this.appendToBuffer(remuxed.mediaSegment, signal, gen);

    const level = this.activeLevelIndex >= 0 ? this.levels[this.activeLevelIndex] : undefined;
    const estimatedBitrateKbps =
      level && level.bandwidth > 0
        ? Math.round(level.bandwidth / 1000)
        : Math.round((tsBytes.byteLength * 8) / Math.max(0.5, segDuration) / 1000);
    const isAudioOnly = remuxed.stats.videoPid < 0 && remuxed.stats.audioPid >= 0;
    const codecLabel = isAudioOnly
      ? `AAC ${Math.max(8, Math.round(remuxed.stats.sampleRate / 1000))} kHz`
      : formatStreamCodecLabel(remuxed.codecString, 'H.264 · AAC');

    if (!this.isStale(gen, signal)) {
      this.callbacks.onTelemetry({
        engineMode: 'wasm-mse',
        videoCodec: codecLabel,
        resolution: isAudioOnly ? 'Solo audio' : `${remuxed.stats.width}×${remuxed.stats.height}`,
        bitrateKbps: estimatedBitrateKbps,
        bufferSeconds: this.getBufferedAhead(),
        wasmPackets: this.totalWasmPackets,
        wasmKeyframes: this.totalWasmKeyframes,
        isAudioOnly,
      });
    }
  }

  private async processAndAppendSegment(
    seg: HlsSegment,
    signal: AbortSignal,
    gen: number,
  ): Promise<void> {
    if (this.isStale(gen, signal) || this.video.error !== null) return;
    if (!this.mediaSource || this.mediaSource.readyState !== 'open') return;

    const cleanSegUri = seg.uri.split('?')[0].toLowerCase();
    const isCmaf = Boolean(seg.mapUri) || cleanSegUri.endsWith('.m4s') || cleanSegUri.endsWith('.mp4');
    const isRawAac = cleanSegUri.endsWith('.aac') || cleanSegUri.endsWith('.aacp');

    if (isCmaf) {
      if (seg.discontinuity) {
        this.lastInitUri = null;
        this.lastInitCodecString = '';
      }
      let initBytes: Uint8Array | null = null;
      const mapCacheKey = seg.mapByteRange
        ? `${seg.mapUri || ''}#${seg.mapByteRange.offset ?? 0}:${seg.mapByteRange.length}`
        : seg.mapUri || '';
      if (seg.mapUri && mapCacheKey !== this.lastInitUri) {
        const { response } = await fetchWithCorsFallback(
          seg.mapUri,
          signal,
          this.preferProxy,
          10000,
          seg.mapByteRange,
        );
        if (this.isStale(gen, signal)) return;
        const rawInit = new Uint8Array(await response.arrayBuffer());
        initBytes = sliceByteRangeIfFullResponse(rawInit, response.status, seg.mapByteRange);
        this.lastInitUri = mapCacheKey;
      }

      const { response } = await fetchWithCorsFallback(
        seg.uri,
        signal,
        this.preferProxy,
        10000,
        seg.byteRange,
      );
      if (this.isStale(gen, signal)) return;
      const rawMedia = new Uint8Array(await response.arrayBuffer());
      const slicedMedia = sliceByteRangeIfFullResponse(rawMedia, response.status, seg.byteRange);
      const mediaBytes = await this.maybeDecryptSegment(
        slicedMedia,
        seg.key,
        seg.sequence,
        signal,
        gen,
      );
      if (this.isStale(gen, signal)) return;

      // Some playlists use .mp4/.m4s extensions for MPEG-TS segments without EXT-X-MAP
      if (!initBytes && !this.sourceBuffer && looksLikeMpegTs(mediaBytes)) {
        await this.appendRemuxedTs(mediaBytes, seg.duration, signal, gen);
      } else {
        const level = this.activeLevelIndex >= 0 ? this.levels[this.activeLevelIndex] : undefined;
        let codec: string;
        if (initBytes) {
          codec = resolveCmafCodecString(initBytes, level?.codecs);
          this.lastInitCodecString = codec;
        } else {
          codec =
            this.lastInitCodecString ||
            this.currentCodecString ||
            resolveCmafCodecString(null, level?.codecs);
        }

        await this.ensureSourceBuffer(codec, signal, gen, Boolean(initBytes));
        if (initBytes) {
          await this.appendToBuffer(initBytes, signal, gen);
        }
        await this.appendToBuffer(mediaBytes, signal, gen);

        if (!this.isStale(gen, signal)) {
          const fallbackRes =
            this.video.videoWidth > 0 && this.video.videoHeight > 0
              ? `${this.video.videoWidth}×${this.video.videoHeight}`
              : 'Auto';
          const levelRes =
            level?.width && level?.height
              ? `${level.width}×${level.height}`
              : level?.height
                ? `${level.height}p`
                : fallbackRes;
          this.callbacks.onTelemetry({
            engineMode: 'fmp4-mse',
            videoCodec: formatStreamCodecLabel(this.currentCodecString || codec),
            resolution: levelRes,
            bitrateKbps: level ? Math.round(level.bandwidth / 1000) : 0,
            bufferSeconds: this.getBufferedAhead(),
            wasmPackets: this.totalWasmPackets,
            wasmKeyframes: this.totalWasmKeyframes,
            isAudioOnly: false,
          });
        }
      }
    } else if (isRawAac) {
      // Radio HLS con segmentos AAC ADTS crudos -> remuxado en Arena WASM
      const engine = await this.ensureWasm();
      const { response } = await fetchWithCorsFallback(seg.uri, signal, this.preferProxy);
      if (this.isStale(gen, signal)) return;
      const rawAac = new Uint8Array(await response.arrayBuffer());
      const aacBytes = await this.maybeDecryptSegment(rawAac, seg.key, seg.sequence, signal, gen);
      if (this.isStale(gen, signal)) return;

      const remuxed = engine.remuxAacSegment(aacBytes);
      if (!remuxed.hasOutput || !remuxed.mediaSegment) return;

      await this.ensureSourceBuffer(remuxed.codecString, signal, gen, Boolean(remuxed.initSegment));
      if (remuxed.initSegment) {
        await this.appendToBuffer(remuxed.initSegment, signal, gen);
      }
      await this.appendToBuffer(remuxed.mediaSegment, signal, gen);

      if (!this.isStale(gen, signal)) {
        this.callbacks.onTelemetry({
          engineMode: 'wasm-aac',
          videoCodec: `AAC (${Math.round(remuxed.stats.sampleRate / 1000)} kHz)`,
          resolution: 'Solo audio',
          bitrateKbps: Math.round((aacBytes.byteLength * 8) / Math.max(0.5, seg.duration) / 1000),
          bufferSeconds: this.getBufferedAhead(),
          wasmPackets: 0,
          wasmKeyframes: 0,
          isAudioOnly: true,
        });
      }
    } else {
      // MPEG-TS path -> Remuxado en Arena zero-alloc de AssemblyScript
      const { response } = await fetchWithCorsFallback(
        seg.uri,
        signal,
        this.preferProxy,
        10000,
        seg.byteRange,
      );
      if (this.isStale(gen, signal)) return;
      const rawTs = new Uint8Array(await response.arrayBuffer());
      const slicedTs = sliceByteRangeIfFullResponse(rawTs, response.status, seg.byteRange);
      const tsBytes = await this.maybeDecryptSegment(slicedTs, seg.key, seg.sequence, signal, gen);
      if (this.isStale(gen, signal)) return;

      await this.appendRemuxedTs(tsBytes, seg.duration, signal, gen);
    }

    if (this.isStale(gen, signal) || this.video.error !== null) return;

    if (!this.hasSeekedInitial && this.video.buffered.length > 0) {
      const start = this.video.buffered.start(0);
      const end = this.video.buffered.end(this.video.buffered.length - 1);
      if (this.pendingResumeTime !== null && this.pendingResumeTime >= start && this.pendingResumeTime <= end) {
        this.video.currentTime = this.pendingResumeTime;
      } else if (this.video.currentTime < start || Math.abs(this.video.currentTime - start) > 30) {
        this.video.currentTime = start + 0.05;
      }
      this.pendingResumeTime = null;
      this.hasSeekedInitial = true;
      await this.tryPlay(signal, gen);
    }

    await this.pruneOldBuffer(signal, gen);

    if (
      !this.isStale(gen, signal) &&
      !this.isLiveStream &&
      this.pendingSegments.length === 0 &&
      this.mediaSource?.readyState === 'open'
    ) {
      try {
        if (!this.sourceBuffer?.updating) {
          this.mediaSource.endOfStream();
        }
      } catch {
        // Ignore if already ended
      }
    }
  }

  private async ensureSourceBuffer(
    codecString: string,
    signal: AbortSignal,
    gen: number,
    allowChangeType = false,
  ): Promise<void> {
    if (this.isStale(gen, signal) || this.video.error !== null) return;
    if (!this.mediaSource || this.mediaSource.readyState !== 'open') return;

    if (this.sourceBuffer) {
      if (
        allowChangeType &&
        codecString &&
        codecString !== this.currentCodecString &&
        MediaSource.isTypeSupported(codecString) &&
        typeof (this.sourceBuffer as SourceBuffer & { changeType?: (t: string) => void }).changeType === 'function'
      ) {
        const sb = this.sourceBuffer as SourceBuffer & { changeType: (t: string) => void };
        if (sb.updating) {
          await new Promise<void>((resolve) => {
            sb.addEventListener('updateend', () => resolve(), { once: true });
          });
        }
        if (this.isStale(gen, signal) || sb !== this.sourceBuffer || this.video.error !== null) return;
        try {
          sb.changeType(codecString);
          this.currentCodecString = codecString;
        } catch {
          // Keep existing SourceBuffer type if changeType is rejected
        }
      }
      return;
    }

    const candidates = [
      codecString,
      'video/mp4; codecs="avc1.640028,mp4a.40.2"',
      'video/mp4; codecs="avc1.42E01E,mp4a.40.2"',
      'video/mp4; codecs="avc1.4d4028"',
      'video/mp4; codecs="avc1.42E01E"',
      'video/mp4; codecs="mp4a.40.2"',
    ];

    const chosen = candidates.find((c) => MediaSource.isTypeSupported(c)) ?? candidates[2];
    this.currentCodecString = chosen;
    this.sourceBuffer = this.mediaSource.addSourceBuffer(chosen);
  }

  private async appendToBuffer(
    bytes: Uint8Array,
    signal: AbortSignal,
    gen: number,
    retried = false,
  ): Promise<void> {
    const sb = this.sourceBuffer;
    if (
      this.isStale(gen, signal) ||
      !sb ||
      !this.mediaSource ||
      this.mediaSource.readyState !== 'open'
    ) {
      return;
    }
    if (this.video.error !== null) {
      throw new Error('Error de decodificación en el reproductor');
    }

    try {
      await new Promise<void>((resolve, reject) => {
        const runAppend = () => {
          if (this.isStale(gen, signal) || sb !== this.sourceBuffer) {
            resolve();
            return;
          }
          if (!this.mediaSource || this.mediaSource.readyState !== 'open') {
            resolve();
            return;
          }
          if (this.video.error !== null) {
            reject(new Error('Error de decodificación en el reproductor'));
            return;
          }

          const cleanup = () => {
            signal.removeEventListener('abort', onAbort);
            sb.removeEventListener('updateend', onUpdateEnd);
            sb.removeEventListener('error', onError);
          };
          const onAbort = () => {
            cleanup();
            resolve();
          };
          const onUpdateEnd = () => {
            cleanup();
            resolve();
          };
          const onError = () => {
            cleanup();
            if (this.isStale(gen, signal)) {
              resolve();
              return;
            }
            reject(new Error(`Error en SourceBuffer (${this.currentCodecString})`));
          };

          signal.addEventListener('abort', onAbort, { once: true });
          sb.addEventListener('updateend', onUpdateEnd, { once: true });
          sb.addEventListener('error', onError, { once: true });
          try {
            const payload =
              bytes.byteOffset === 0 && bytes.byteLength === bytes.buffer.byteLength
                ? (bytes as Uint8Array<ArrayBuffer>)
                : bytes.slice();
            sb.appendBuffer(payload);
          } catch (err) {
            cleanup();
            if (this.isStale(gen, signal)) {
              resolve();
              return;
            }
            reject(err);
          }
        };

        if (sb.updating) {
          const onWaitAbort = () => {
            sb.removeEventListener('updateend', onWaitDone);
            resolve();
          };
          const onWaitDone = () => {
            signal.removeEventListener('abort', onWaitAbort);
            runAppend();
          };
          signal.addEventListener('abort', onWaitAbort, { once: true });
          sb.addEventListener('updateend', onWaitDone, { once: true });
        } else {
          runAppend();
        }
      });
    } catch (err) {
      if (this.isStale(gen, signal)) return;
      const msg = err instanceof Error ? err.message : String(err);
      const isQuota =
        this.video.error === null &&
        ((err instanceof DOMException && err.name === 'QuotaExceededError') ||
          /quota|full/i.test(msg));
      if (isQuota && !retried) {
        await this.freeSpaceOnQuota(signal, gen);
        await this.appendToBuffer(bytes, signal, gen, true);
        return;
      }
      throw err;
    }
  }

  private async removeRange(
    start: number,
    end: number,
    signal: AbortSignal,
    gen: number,
  ): Promise<void> {
    const sb = this.sourceBuffer;
    if (
      this.isStale(gen, signal) ||
      !sb ||
      !this.mediaSource ||
      this.mediaSource.readyState !== 'open' ||
      this.video.error !== null
    ) {
      return;
    }
    if (end <= start) return;

    await new Promise<void>((resolve) => {
      const exec = () => {
        if (
          this.isStale(gen, signal) ||
          sb !== this.sourceBuffer ||
          !this.mediaSource ||
          this.mediaSource.readyState !== 'open' ||
          this.video.error !== null
        ) {
          resolve();
          return;
        }
        const onDone = () => {
          signal.removeEventListener('abort', onDone);
          sb.removeEventListener('updateend', onDone);
          resolve();
        };
        signal.addEventListener('abort', onDone, { once: true });
        sb.addEventListener('updateend', onDone, { once: true });
        try {
          sb.remove(start, end);
        } catch {
          onDone();
        }
      };
      if (sb.updating) {
        sb.addEventListener('updateend', exec, { once: true });
      } else {
        exec();
      }
    });
  }

  private async freeSpaceOnQuota(signal: AbortSignal, gen: number): Promise<void> {
    if (this.isStale(gen, signal) || this.video.buffered.length === 0) return;
    const start = this.video.buffered.start(0);
    const cur = this.video.currentTime;
    if (cur - 2 > start) {
      await this.removeRange(start, cur - 2, signal, gen);
    }
    if (!this.isStale(gen, signal) && this.video.buffered.length > 0) {
      const lastEnd = this.video.buffered.end(this.video.buffered.length - 1);
      if (lastEnd > cur + 6) {
        await this.removeRange(cur + 6, lastEnd, signal, gen);
      }
    }
  }

  private async pruneOldBuffer(signal: AbortSignal, gen: number): Promise<void> {
    const sb = this.sourceBuffer;
    if (
      this.isStale(gen, signal) ||
      !sb ||
      sb.updating ||
      this.video.error !== null ||
      this.video.buffered.length === 0
    ) {
      return;
    }
    const cur = this.video.currentTime;
    const start = this.video.buffered.start(0);
    const pruneTo = cur - 10;
    if (pruneTo > start + 4) {
      await this.removeRange(start, pruneTo, signal, gen);
    } else if (this.video.buffered.length > 1) {
      const firstEnd = this.video.buffered.end(0);
      if (firstEnd < cur - 4) {
        await this.removeRange(start, firstEnd, signal, gen);
      }
    }
  }

  private getBufferedAhead(): number {
    if (this.video.buffered.length === 0) return 0;
    const t = this.video.currentTime;
    for (let i = 0; i < this.video.buffered.length; i++) {
      const start = this.video.buffered.start(i);
      const end = this.video.buffered.end(i);
      if (t >= start - 0.5 && t <= end) {
        return Math.max(0, end - t);
      }
    }
    return 0;
  }

  private updateBufferTelemetry(): void {
    if (this.video.error !== null) return;
    if (this.video.buffered.length > 0) {
      const start = this.video.buffered.start(0);
      if (!this.video.paused && this.video.currentTime < start - 0.25) {
        this.video.currentTime = start + 0.05;
      }
      const end = this.video.buffered.end(this.video.buffered.length - 1);
      const atEdge = end - this.video.currentTime < 12;
      this.callbacks.onLiveState(this.isLiveStream, atEdge);
    }
  }

  private async tryPlay(signal: AbortSignal, gen: number): Promise<void> {
    if (this.isStale(gen, signal)) return;
    try {
      await this.video.play();
      if (!this.isStale(gen, signal) && !this.video.error) {
        this.emitStatus('playing');
      }
    } catch (err) {
      if (this.isStale(gen, signal) || this.video.error) {
        return;
      }
      const errName = err instanceof DOMException ? err.name : '';
      if (errName === 'NotAllowedError') {
        if (!this.video.muted) {
          this.video.muted = true;
          try {
            await this.video.play();
            if (!this.isStale(gen, signal) && !this.video.error) {
              this.emitStatus('playing');
            }
            return;
          } catch {
            // Stay paused ready for user play click
          }
        }
        if (!this.isStale(gen, signal)) {
          this.emitStatus('paused');
        }
        return;
      }
      if (errName === 'NotSupportedError') {
        this.clearTimers();
        this.emitStatus('error', 'Formato o señal no compatible o inaccesible.');
        return;
      }
      if (!this.isStale(gen, signal) && !this.video.error) {
        this.emitStatus('paused');
      }
    }
  }

  private clearTimers(): void {
    if (this.pollTimer !== null) {
      clearInterval(this.pollTimer);
      this.pollTimer = null;
    }
    if (this.bufferPumpTimer !== null) {
      clearInterval(this.bufferPumpTimer);
      this.bufferPumpTimer = null;
    }
  }

  private teardownMseOnly(): void {
    const sb = this.sourceBuffer;
    const ms = this.mediaSource;
    const objUrl = this.objectUrl;

    // Detach instance fields BEFORE abort()/removeSourceBuffer() so synchronous updateend/abort listeners see stale state
    this.sourceBuffer = null;
    this.mediaSource = null;
    this.objectUrl = null;

    if (sb && ms && ms.readyState === 'open') {
      try {
        if (sb.updating) sb.abort();
        ms.removeSourceBuffer(sb);
      } catch {
        // Ignore
      }
    }
    if (objUrl) {
      URL.revokeObjectURL(objUrl);
    }
  }

  teardownPlayback(): void {
    this.streamGen++;
    this.abortController?.abort();
    this.abortController = null;
    if (this.radioFallbackHandler) {
      this.video.removeEventListener('error', this.radioFallbackHandler);
      this.radioFallbackHandler = null;
    }
    if (this.videoErrorHandler) {
      this.video.removeEventListener('error', this.videoErrorHandler);
      this.videoErrorHandler = null;
    }
    this.clearTimers();
    this.appendedSequences.clear();
    this.pendingSegments = [];
    this.lastInitUri = null;
    this.lastInitCodecString = '';
    this.currentCodecString = '';
    this.appendChain = Promise.resolve();
    this.wasmEngine?.reset();
    this.teardownMseOnly();
    this.video.removeAttribute('src');
    this.video.load();
  }

  destroy(): void {
    this.destroyed = true;
    this.teardownPlayback();
    this.aesKeyCache.clear();
  }
}
