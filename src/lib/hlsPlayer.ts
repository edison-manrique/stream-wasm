import { HlsWasmEngine } from './hlsWasm';
import { parseHlsManifest, type HlsSegment, type ParsedHlsManifest } from './m3uParser';
import type { ChannelMediaType, HlsQualityLevel, PlaybackStatus, PlayerTelemetry } from '../types/iptv';

export interface HlsPlayerCallbacks {
  onStatus: (status: PlaybackStatus, errorMessage?: string) => void;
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
): Promise<{ response: Response; usedProxy: boolean }> {
  const timeoutCtrl = new AbortController();
  const timer = setTimeout(() => timeoutCtrl.abort(), timeoutMs);
  const onParentAbort = () => timeoutCtrl.abort();
  signal.addEventListener('abort', onParentAbort, { once: true });

  try {
    if (url.startsWith('/') || url.startsWith('blob:')) {
      const response = await fetch(url, { signal: timeoutCtrl.signal });
      if (!response.ok) {
        throw new Error(`Señal no disponible (HTTP ${response.status})`);
      }
      return { response, usedProxy: false };
    }

    let lastStatus = 0;
    if (!preferProxy) {
      try {
        const response = await fetch(url, { signal: timeoutCtrl.signal, mode: 'cors' });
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
      const proxied = await fetch(toProxiedUrl(url), { signal: timeoutCtrl.signal });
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

  private appendedSequences = new Set<number>();
  private pendingSegments: HlsSegment[] = [];
  private lastInitUri: string | null = null;
  private currentCodecString = '';
  private appendChain: Promise<void> = Promise.resolve();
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

  async load(streamUrl: string, mediaType: ChannelMediaType = 'tv'): Promise<void> {
    this.teardownPlayback();
    if (this.destroyed) return;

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

    this.callbacks.onStatus('loading');
    this.callbacks.onLevels([], -1);

    const cleanPath = streamUrl.split('?')[0].toLowerCase();
    const isHlsPlaylist = cleanPath.endsWith('.m3u8') || cleanPath.includes('.m3u8');

    // Direct Audio Radio (Icecast / Shoutcast / MP3 / AAC / OGG)
    if (mediaType === 'radio' && !isHlsPlaylist) {
      await this.loadDirectRadioStream(streamUrl, signal);
      return;
    }

    // Direct non-HLS video check
    if (cleanPath.endsWith('.mp4') || cleanPath.endsWith('.webm')) {
      this.attachVideoErrorListener(signal, 'El flujo de video directo no responde.');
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
      await this.tryPlay();
      return;
    }

    try {
      await this.ensureWasm();
      if (signal.aborted) return;

      const { response, usedProxy } = await fetchWithCorsFallback(streamUrl, signal, false);
      this.preferProxy = usedProxy;
      const contentType = (response.headers.get('content-type') || '').toLowerCase();

      // Si el servidor responde directamente con un stream de audio continuo
      if (contentType.startsWith('audio/') && !contentType.includes('mpegurl')) {
        await this.loadDirectRadioStream(streamUrl, signal);
        return;
      }

      const manifestText = await response.text();
      if (signal.aborted) return;

      if (!manifestText.includes('#EXTM3U')) {
        if (mediaType === 'radio') {
          await this.loadDirectRadioStream(streamUrl, signal);
          return;
        }
        this.attachVideoErrorListener(signal, 'La URL no devolvió una señal de video válida.');
        this.video.src = usedProxy ? toProxiedUrl(streamUrl) : streamUrl;
        await this.tryPlay();
        return;
      }

      const parsed = parseHlsManifest(manifestText, streamUrl);
      if (parsed.isMaster && parsed.levels.length > 0) {
        this.levels = parsed.levels;
        const preferredIdx = this.pickInitialLevelIndex(parsed.levels);
        this.activeLevelIndex = preferredIdx;
        this.callbacks.onLevels(this.levels, preferredIdx);
        this.mediaUrl = this.levels[preferredIdx].url;
        await this.startMediaPlaylist(this.mediaUrl, signal);
      } else {
        await this.startMediaPlaylist(streamUrl, signal, parsed);
      }
    } catch (err) {
      if (signal.aborted || this.destroyed) return;

      if (mediaType === 'radio') {
        await this.loadDirectRadioStream(streamUrl, signal);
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
        this.attachVideoErrorListener(signal, 'Bloqueo CORS, GeoIP o señal HLS inaccesible.');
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
        await this.tryPlay();
        return;
      }

      this.callbacks.onStatus('error', msg);
    }
  }

  private attachVideoErrorListener(signal: AbortSignal, fallbackMessage: string): void {
    if (this.videoErrorHandler) {
      this.video.removeEventListener('error', this.videoErrorHandler);
    }
    const handler = () => {
      if (signal.aborted || this.destroyed) return;
      this.clearTimers();
      this.callbacks.onStatus('error', fallbackMessage);
    };
    this.videoErrorHandler = handler;
    this.video.addEventListener('error', handler);
  }

  private async loadDirectRadioStream(streamUrl: string, signal: AbortSignal): Promise<void> {
    if (signal.aborted || this.destroyed) return;
    await this.ensureWasm().catch(() => null);
    if (signal.aborted || this.destroyed) return;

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
      if (signal.aborted || this.destroyed) return;
      if (!triedFallback) {
        triedFallback = true;
        this.video.src = useProxyFirst ? streamUrl : toProxiedUrl(streamUrl);
        void this.tryPlay();
      } else {
        this.callbacks.onStatus('error', 'No se pudo conectar con la emisora de radio.');
      }
    };

    this.radioFallbackHandler = onRadioError;
    this.video.addEventListener('error', onRadioError);
    this.video.src = useProxyFirst ? toProxiedUrl(streamUrl) : streamUrl;
    await this.tryPlay();
  }

  async setQualityLevel(levelIndex: number): Promise<void> {
    if (!this.levels.length || levelIndex < 0 || levelIndex >= this.levels.length) return;
    if (levelIndex === this.activeLevelIndex) return;

    const currentTime = this.video.currentTime;
    this.activeLevelIndex = levelIndex;
    this.callbacks.onLevels(this.levels, levelIndex);

    this.abortController?.abort();
    this.abortController = new AbortController();
    const signal = this.abortController.signal;

    this.clearTimers();
    this.appendedSequences.clear();
    this.pendingSegments = [];
    this.lastInitUri = null;
    this.appendChain = Promise.resolve();
    this.hasSeekedInitial = false;
    this.pendingResumeTime = !this.isLiveStream && currentTime > 0 ? currentTime : null;
    this.wasmEngine?.reset();
    this.teardownMseOnly();

    this.mediaUrl = this.levels[levelIndex].url;
    this.callbacks.onStatus('loading');
    try {
      await this.startMediaPlaylist(this.mediaUrl, signal, undefined, currentTime);
    } catch (err) {
      if (!signal.aborted) {
        const msg = err instanceof Error ? err.message : 'Error al cambiar calidad';
        this.callbacks.onStatus('error', msg);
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
    preparsed?: ParsedHlsManifest,
    resumeAtTime?: number,
  ): Promise<void> {
    let manifest = preparsed;
    if (!manifest) {
      const { response } = await fetchWithCorsFallback(playlistUrl, signal, this.preferProxy);
      const text = await response.text();
      if (signal.aborted) return;
      manifest = parseHlsManifest(text, playlistUrl);
    }

    if (manifest.segments.length === 0) {
      throw new Error('La lista HLS no contiene segmentos reproducibles');
    }

    this.isLiveStream = !manifest.isEndList;
    this.callbacks.onLiveState(this.isLiveStream, true);

    if (!('MediaSource' in window)) {
      if (this.video.canPlayType('application/vnd.apple.mpegurl')) {
        this.video.src = this.preferProxy ? toProxiedUrl(playlistUrl) : playlistUrl;
        await this.tryPlay();
        return;
      }
      throw new Error('MediaSource Extensions no está disponible en este navegador');
    }

    if (!this.mediaSource || this.mediaSource.readyState !== 'open') {
      await this.initMediaSource(signal);
      if (signal.aborted) return;
    }

    if (this.isLiveStream) {
      const startIdx = Math.max(0, manifest.segments.length - 2);
      for (let i = startIdx; i < manifest.segments.length; i++) {
        this.enqueueSegmentIfNew(manifest.segments[i]);
      }
      this.scheduleLivePoll(playlistUrl, manifest.targetDuration, signal);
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

    this.pumpQueue(signal);
    this.bufferPumpTimer = window.setInterval(() => {
      if (!signal.aborted) {
        this.pumpQueue(signal);
        this.updateBufferTelemetry();
      }
    }, 450);
  }

  private enqueueSegmentIfNew(seg: HlsSegment): void {
    if (this.appendedSequences.has(seg.sequence)) return;
    if (this.pendingSegments.some((s) => s.sequence === seg.sequence)) return;
    this.pendingSegments.push(seg);
  }

  private scheduleLivePoll(playlistUrl: string, targetDuration: number, signal: AbortSignal): void {
    const intervalMs = Math.max(2000, Math.min(6000, (targetDuration * 1000) / 2));
    let consecutiveFailures = 0;
    this.pollTimer = window.setInterval(async () => {
      if (signal.aborted || this.destroyed) return;
      try {
        const { response } = await fetchWithCorsFallback(playlistUrl, signal, this.preferProxy);
        const text = await response.text();
        if (signal.aborted) return;
        consecutiveFailures = 0;
        const manifest = parseHlsManifest(text, playlistUrl);
        for (const seg of manifest.segments) {
          this.enqueueSegmentIfNew(seg);
        }
        this.pumpQueue(signal);
      } catch (err) {
        consecutiveFailures++;
        if (consecutiveFailures >= 2 && !signal.aborted && !this.destroyed && this.video.buffered.length === 0) {
          this.clearTimers();
          const msg = err instanceof Error ? err.message : 'Señal interrumpida';
          this.callbacks.onStatus('error', msg);
        }
      }
    }, intervalMs);
  }

  private initMediaSource(signal: AbortSignal): Promise<void> {
    this.teardownMseOnly();
    return new Promise((resolve, reject) => {
      const ms = new MediaSource();
      this.mediaSource = ms;
      this.objectUrl = URL.createObjectURL(ms);

      const onOpen = () => {
        ms.removeEventListener('sourceopen', onOpen);
        resolve();
      };
      const onError = () => {
        ms.removeEventListener('sourceopen', onOpen);
        reject(new Error('No se pudo inicializar MediaSource'));
      };

      ms.addEventListener('sourceopen', onOpen, { once: true });
      ms.addEventListener('error', onError, { once: true });

      if (signal.aborted) {
        reject(new DOMException('Aborted', 'AbortError'));
        return;
      }

      this.video.src = this.objectUrl;
    });
  }

  private pumpQueue(signal: AbortSignal): void {
    if (signal.aborted || this.destroyed) return;
    if (this.pendingSegments.length === 0) return;

    const bufferedAhead = this.getBufferedAhead();
    if (bufferedAhead > 14) return;

    const nextSeg = this.pendingSegments.shift()!;
    this.appendedSequences.add(nextSeg.sequence);

    this.appendChain = this.appendChain
      .then(async () => {
        await this.processAndAppendSegment(nextSeg, signal);
        if (
          !signal.aborted &&
          !this.destroyed &&
          this.pendingSegments.length > 0 &&
          this.getBufferedAhead() < 12
        ) {
          this.pumpQueue(signal);
        }
      })
      .catch((err) => {
        if (!signal.aborted && !this.destroyed) {
          this.clearTimers();
          const msg = err instanceof Error ? err.message : 'Error decodificando segmento';
          this.callbacks.onStatus('error', msg);
        }
      });
  }

  private async processAndAppendSegment(seg: HlsSegment, signal: AbortSignal): Promise<void> {
    if (signal.aborted || this.destroyed) return;
    if (!this.mediaSource || this.mediaSource.readyState !== 'open') return;

    const cleanSegUri = seg.uri.split('?')[0].toLowerCase();
    const isCmaf = Boolean(seg.mapUri) || cleanSegUri.endsWith('.m4s') || cleanSegUri.endsWith('.mp4');
    const isRawAac = cleanSegUri.endsWith('.aac') || cleanSegUri.endsWith('.aacp');

    if (isCmaf) {
      let initBytes: Uint8Array | null = null;
      if (seg.mapUri && seg.mapUri !== this.lastInitUri) {
        const { response } = await fetchWithCorsFallback(seg.mapUri, signal, this.preferProxy);
        initBytes = new Uint8Array(await response.arrayBuffer());
        this.lastInitUri = seg.mapUri;
      }
      const { response } = await fetchWithCorsFallback(seg.uri, signal, this.preferProxy);
      const mediaBytes = new Uint8Array(await response.arrayBuffer());
      if (signal.aborted) return;

      const level = this.activeLevelIndex >= 0 ? this.levels[this.activeLevelIndex] : undefined;
      const codec = level?.codecs
        ? `video/mp4; codecs="${level.codecs}"`
        : 'video/mp4; codecs="avc1.640028,mp4a.40.2"';

      await this.ensureSourceBuffer(codec);
      if (initBytes) {
        await this.appendToBuffer(initBytes);
      }
      await this.appendToBuffer(mediaBytes);

      this.callbacks.onTelemetry({
        engineMode: 'fmp4-mse',
        videoCodec: level?.codecs || 'H.264 / AAC (CMAF)',
        resolution: level?.height ? `${level.width ?? ''}x${level.height}` : 'Adaptativo',
        bitrateKbps: level ? Math.round(level.bandwidth / 1000) : 0,
        bufferSeconds: this.getBufferedAhead(),
        wasmPackets: this.totalWasmPackets,
        wasmKeyframes: this.totalWasmKeyframes,
        isAudioOnly: false,
      });
    } else if (isRawAac) {
      // Radio HLS con segmentos AAC ADTS crudos -> remuxado en Arena WASM
      const engine = await this.ensureWasm();
      const { response } = await fetchWithCorsFallback(seg.uri, signal, this.preferProxy);
      const aacBytes = new Uint8Array(await response.arrayBuffer());
      if (signal.aborted) return;

      const remuxed = engine.remuxAacSegment(aacBytes);
      if (!remuxed.hasOutput || !remuxed.mediaSegment) return;

      await this.ensureSourceBuffer(remuxed.codecString);
      if (remuxed.initSegment) {
        await this.appendToBuffer(remuxed.initSegment);
      }
      await this.appendToBuffer(remuxed.mediaSegment);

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
    } else {
      // MPEG-TS path -> Remuxado en Arena zero-alloc de AssemblyScript
      const engine = await this.ensureWasm();
      const { response } = await fetchWithCorsFallback(seg.uri, signal, this.preferProxy);
      const tsBytes = new Uint8Array(await response.arrayBuffer());
      if (signal.aborted) return;

      const remuxed = engine.remuxTsSegment(tsBytes);
      if (!remuxed.hasOutput || !remuxed.mediaSegment) {
        return;
      }

      this.totalWasmPackets = remuxed.stats.processedPackets;
      this.totalWasmKeyframes = remuxed.stats.keyframeCount;

      await this.ensureSourceBuffer(remuxed.codecString);
      if (remuxed.initSegment) {
        await this.appendToBuffer(remuxed.initSegment);
      }
      await this.appendToBuffer(remuxed.mediaSegment);

      const level = this.activeLevelIndex >= 0 ? this.levels[this.activeLevelIndex] : undefined;
      const estimatedBitrateKbps =
        level && level.bandwidth > 0
          ? Math.round(level.bandwidth / 1000)
          : Math.round((tsBytes.byteLength * 8) / Math.max(0.5, seg.duration) / 1000);
      const isAudioOnly = remuxed.stats.videoPid < 0 && remuxed.stats.audioPid >= 0;

      this.callbacks.onTelemetry({
        engineMode: 'wasm-mse',
        videoCodec: isAudioOnly ? 'AAC (TS Audio)' : `H.264 (${remuxed.stats.avcCodecHex}) · AAC`,
        resolution: isAudioOnly ? 'Solo audio' : `${remuxed.stats.width}×${remuxed.stats.height}`,
        bitrateKbps: estimatedBitrateKbps,
        bufferSeconds: this.getBufferedAhead(),
        wasmPackets: this.totalWasmPackets,
        wasmKeyframes: this.totalWasmKeyframes,
        isAudioOnly,
      });
    }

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
      await this.tryPlay();
    }

    await this.pruneOldBuffer();

    if (!this.isLiveStream && this.pendingSegments.length === 0 && this.mediaSource?.readyState === 'open') {
      try {
        if (!this.sourceBuffer?.updating) {
          this.mediaSource.endOfStream();
        }
      } catch {
        // Ignore if already ended
      }
    }
  }

  private async ensureSourceBuffer(codecString: string): Promise<void> {
    if (!this.mediaSource || this.mediaSource.readyState !== 'open') return;
    if (this.sourceBuffer) return;

    const candidates = [
      codecString,
      'video/mp4; codecs="avc1.640028,mp4a.40.2"',
      'video/mp4; codecs="avc1.42E01E,mp4a.40.2"',
      'video/mp4; codecs="mp4a.40.2"',
      'video/mp4; codecs="avc1.42E01E"',
    ];

    const chosen = candidates.find((c) => MediaSource.isTypeSupported(c)) ?? candidates[2];
    this.currentCodecString = chosen;
    this.sourceBuffer = this.mediaSource.addSourceBuffer(chosen);
  }

  private async appendToBuffer(bytes: Uint8Array, retried = false): Promise<void> {
    const sb = this.sourceBuffer;
    if (!sb || !this.mediaSource || this.mediaSource.readyState !== 'open') {
      return;
    }

    try {
      await new Promise<void>((resolve, reject) => {
        const runAppend = () => {
          if (!this.mediaSource || this.mediaSource.readyState !== 'open') {
            resolve();
            return;
          }
          const onUpdateEnd = () => {
            sb.removeEventListener('error', onError);
            resolve();
          };
          const onError = () => {
            sb.removeEventListener('updateend', onUpdateEnd);
            reject(new Error(`Error en SourceBuffer (${this.currentCodecString})`));
          };
          sb.addEventListener('updateend', onUpdateEnd, { once: true });
          sb.addEventListener('error', onError, { once: true });
          try {
            const payload =
              bytes.byteOffset === 0 && bytes.byteLength === bytes.buffer.byteLength
                ? (bytes as Uint8Array<ArrayBuffer>)
                : bytes.slice();
            sb.appendBuffer(payload);
          } catch (err) {
            sb.removeEventListener('updateend', onUpdateEnd);
            sb.removeEventListener('error', onError);
            reject(err);
          }
        };

        if (sb.updating) {
          sb.addEventListener('updateend', runAppend, { once: true });
        } else {
          runAppend();
        }
      });
    } catch (err) {
      const msg = err instanceof Error ? err.message : String(err);
      const isQuota =
        (err instanceof DOMException && err.name === 'QuotaExceededError') ||
        /quota|full/i.test(msg);
      if (isQuota && !retried) {
        await this.freeSpaceOnQuota();
        await this.appendToBuffer(bytes, true);
        return;
      }
      throw err;
    }
  }

  private async removeRange(start: number, end: number): Promise<void> {
    const sb = this.sourceBuffer;
    if (!sb || !this.mediaSource || this.mediaSource.readyState !== 'open') return;
    if (end <= start) return;

    await new Promise<void>((resolve) => {
      const exec = () => {
        if (!this.mediaSource || this.mediaSource.readyState !== 'open') {
          resolve();
          return;
        }
        sb.addEventListener('updateend', () => resolve(), { once: true });
        try {
          sb.remove(start, end);
        } catch {
          resolve();
        }
      };
      if (sb.updating) {
        sb.addEventListener('updateend', exec, { once: true });
      } else {
        exec();
      }
    });
  }

  private async freeSpaceOnQuota(): Promise<void> {
    if (this.video.buffered.length === 0) return;
    const start = this.video.buffered.start(0);
    const cur = this.video.currentTime;
    if (cur - 2 > start) {
      await this.removeRange(start, cur - 2);
    }
    if (this.video.buffered.length > 0) {
      const lastEnd = this.video.buffered.end(this.video.buffered.length - 1);
      if (lastEnd > cur + 6) {
        await this.removeRange(cur + 6, lastEnd);
      }
    }
  }

  private async pruneOldBuffer(): Promise<void> {
    const sb = this.sourceBuffer;
    if (!sb || sb.updating || this.video.buffered.length === 0) return;
    const cur = this.video.currentTime;
    const start = this.video.buffered.start(0);
    const pruneTo = cur - 10;
    if (pruneTo > start + 4) {
      await this.removeRange(start, pruneTo);
    } else if (this.video.buffered.length > 1) {
      const firstEnd = this.video.buffered.end(0);
      if (firstEnd < cur - 4) {
        await this.removeRange(start, firstEnd);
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

  private async tryPlay(): Promise<void> {
    try {
      await this.video.play();
      if (!this.video.error) {
        this.callbacks.onStatus('playing');
      }
    } catch (err) {
      if (this.video.error) {
        return;
      }
      const errName = err instanceof DOMException ? err.name : '';
      if (errName === 'NotAllowedError') {
        if (!this.video.muted) {
          this.video.muted = true;
          try {
            await this.video.play();
            if (!this.video.error) {
              this.callbacks.onStatus('playing');
            }
            return;
          } catch {
            // Stay paused ready for user play click
          }
        }
        this.callbacks.onStatus('paused');
        return;
      }
      if (errName === 'NotSupportedError') {
        this.clearTimers();
        this.callbacks.onStatus('error', 'Formato o señal no compatible o inaccesible.');
        return;
      }
      if (!this.video.error) {
        this.callbacks.onStatus('paused');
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
    if (this.sourceBuffer && this.mediaSource?.readyState === 'open') {
      try {
        if (this.sourceBuffer.updating) this.sourceBuffer.abort();
        this.mediaSource.removeSourceBuffer(this.sourceBuffer);
      } catch {
        // Ignore
      }
    }
    this.sourceBuffer = null;
    this.mediaSource = null;
    if (this.objectUrl) {
      URL.revokeObjectURL(this.objectUrl);
      this.objectUrl = null;
    }
  }

  teardownPlayback(): void {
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
    this.appendChain = Promise.resolve();
    this.wasmEngine?.reset();
    this.teardownMseOnly();
    this.video.removeAttribute('src');
    this.video.load();
  }

  destroy(): void {
    this.destroyed = true;
    this.teardownPlayback();
  }
}
