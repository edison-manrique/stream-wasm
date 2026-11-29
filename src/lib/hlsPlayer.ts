import { HlsWasmEngine, WasmErrorFlag } from './hlsWasm';
import {
  parseHlsManifest,
  type HlsByteRange,
  type HlsKeyInfo,
  type HlsSegment,
  type ParsedHlsManifest,
} from './m3uParser';
import {
  formatStreamCodecLabel,
  inspectMp4FragmentBaseTimeSec,
  inspectMp4Init,
  looksLikeMpegTs,
  resolveCmafCodecString,
} from './mp4Inspect';
import {
  type BufferedTimeRange,
  type LiveTrackCursorState,
  computeBufferedAhead,
  createLiveTrackCursor,
  findGapJumpTarget,
  seedInitialLiveWindow,
  selectNewLiveSegments,
} from './hlsTimeline';
import type { ChannelMediaType, HlsQualityLevel, PlaybackStatus, PlayerTelemetry } from '../types/iptv';

export interface HlsPlayerCallbacks {
  onStatus: (status: PlaybackStatus, errorMessage?: string, sourceUrl?: string) => void;
  onLevels: (levels: HlsQualityLevel[], activeIndex: number) => void;
  onTelemetry: (telemetry: PlayerTelemetry) => void;
  onLiveState: (isLive: boolean, atLiveEdge: boolean) => void;
}

interface TrackState {
  kind: 'video' | 'audio';
  playlistUrl: string;
  sourceBuffer: SourceBuffer | null;
  appendedSequences: Set<number>;
  cursor: LiveTrackCursorState;
  retriedUris: Set<string>;
  pendingSegments: HlsSegment[];
  lastInitUri: string | null;
  lastInitCodecString: string;
  currentCodecString: string;
  timescale: number;
  timestampOffset: number;
  hasAppended: boolean;
  appendedCount: number;
  initialBaseSec: number | null;
  isAppending: boolean;
  pollInFlight: boolean;
  consecutiveFailures: number;
  failed: boolean;
  pollTimer: number | null;
  appendChain: Promise<void>;
}

interface DiscontinuitySync {
  ptsSec: number;
  shift: number;
  anchorEnd: number;
}

function createTrackState(kind: 'video' | 'audio', playlistUrl: string): TrackState {
  return {
    kind,
    playlistUrl,
    sourceBuffer: null,
    appendedSequences: new Set<number>(),
    cursor: createLiveTrackCursor(),
    retriedUris: new Set<string>(),
    pendingSegments: [],
    lastInitUri: null,
    lastInitCodecString: '',
    currentCodecString: '',
    timescale: kind === 'audio' ? 48000 : 90000,
    timestampOffset: 0,
    hasAppended: false,
    appendedCount: 0,
    initialBaseSec: null,
    isAppending: false,
    pollInFlight: false,
    consecutiveFailures: 0,
    failed: false,
    pollTimer: null,
    appendChain: Promise.resolve(),
  };
}

function extractCodecTokens(codecString: string): string[] {
  if (!codecString) return [];
  const match = codecString.match(/codecs\s*=\s*"([^"]+)"/i);
  const raw = match ? match[1] : codecString;
  return raw
    .split(',')
    .map((t) => t.trim())
    .filter(Boolean);
}

function resolveInitialTrackCodec(kind: 'video' | 'audio', declaredCodecs?: string): string {
  const tokens = extractCodecTokens(declaredCodecs || '');
  if (kind === 'audio') {
    const audioToken =
      tokens.find((t) => /^(mp4a|ac-3|ec-3|opus|flac)/i.test(t)) || 'mp4a.40.2';
    return `audio/mp4; codecs="${audioToken}"`;
  }
  const videoToken =
    tokens.find((t) => /^(avc[13]|hev1|hvc1|vp0?9|av01)/i.test(t)) || 'avc1.640028';
  return `video/mp4; codecs="${videoToken}"`;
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
  private audioWasmEngine: HlsWasmEngine | null = null;
  private abortController: AbortController | null = null;
  private mediaSource: MediaSource | null = null;
  private objectUrl: string | null = null;
  private bufferPumpTimer: number | null = null;

  private masterUrl = '';
  private mediaUrl = '';
  private levels: HlsQualityLevel[] = [];
  private activeLevelIndex = -1;
  private preferProxy = false;
  private isLiveStream = true;
  private destroyed = false;
  private streamGen = 0;

  private videoTrack: TrackState | null = null;
  private audioTrack: TrackState | null = null;
  private firstVideoReadyPromise: Promise<void> | null = null;
  private resolveFirstVideoReady: (() => void) | null = null;
  private lastDiscontinuitySync: DiscontinuitySync | null = null;

  private aesKeyCache = new Map<string, CryptoKey>();
  private hasSeekedInitial = false;
  private pendingResumeTime: number | null = null;
  private totalWasmPackets = 0;
  private totalWasmKeyframes = 0;
  private lastVideoWidth = 0;
  private lastVideoHeight = 0;
  private lastAudioSampleRate = 48000;
  private isSingleTrackAudioOnly = false;
  private lastEngineMode: PlayerTelemetry['engineMode'] = 'wasm-mse';
  private lastBitrateKbps = 0;

  private radioFallbackHandler: (() => void) | null = null;
  private videoErrorHandler: (() => void) | null = null;
  private stallMonitorHandler: (() => void) | null = null;
  private lastPlaybackTime = -1;
  private lastPlaybackProgressAt = 0;
  private lastStallRecoveryAt = 0;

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

  private async ensureAudioWasm(): Promise<HlsWasmEngine> {
    if (!this.audioWasmEngine) {
      this.audioWasmEngine = await HlsWasmEngine.create();
    }
    return this.audioWasmEngine;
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

  private getActiveTracks(): TrackState[] {
    const out: TrackState[] = [];
    if (this.videoTrack) out.push(this.videoTrack);
    if (this.audioTrack) out.push(this.audioTrack);
    return out;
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
    this.lastVideoWidth = 0;
    this.lastVideoHeight = 0;
    this.lastAudioSampleRate = 48000;
    this.isSingleTrackAudioOnly = false;
    this.lastDiscontinuitySync = null;
    this.lastPlaybackTime = -1;
    this.lastPlaybackProgressAt = Date.now();
    this.lastStallRecoveryAt = 0;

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
        const chosenLevel = this.levels[preferredIdx];
        this.mediaUrl = chosenLevel.url;
        await this.startMediaPlaylist(chosenLevel.url, signal, gen, undefined, undefined, chosenLevel.audioUrl);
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
      for (const track of this.getActiveTracks()) {
        track.pendingSegments = [];
      }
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
    this.resolveFirstVideoGate();
    this.videoTrack = null;
    this.audioTrack = null;
    this.lastDiscontinuitySync = null;
    this.hasSeekedInitial = false;
    this.lastPlaybackTime = -1;
    this.lastPlaybackProgressAt = Date.now();
    this.lastStallRecoveryAt = 0;
    this.pendingResumeTime = !this.isLiveStream && currentTime > 0 ? currentTime : null;
    this.wasmEngine?.reset();
    this.audioWasmEngine?.reset();
    this.teardownMseOnly();
    if (this.video.error) {
      this.video.removeAttribute('src');
      this.video.load();
    }

    const chosenLevel = this.levels[levelIndex];
    this.mediaUrl = chosenLevel.url;
    this.emitStatus('loading');
    try {
      await this.startMediaPlaylist(chosenLevel.url, signal, gen, undefined, currentTime, chosenLevel.audioUrl);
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
      const target = Math.max(0, end - 0.5);
      this.video.currentTime = target;
      this.lastPlaybackTime = target;
      this.lastPlaybackProgressAt = Date.now();
      this.callbacks.onLiveState(this.isLiveStream, true);
      if (this.video.paused && this.video.error === null) {
        void this.video.play().catch(() => {});
      }
    }
  }

  private pickInitialLevelIndex(levels: HlsQualityLevel[]): number {
    if (levels.length === 1) return 0;
    const ideal = levels.findIndex((l) => l.bandwidth <= 3_500_000 && l.bandwidth >= 800_000);
    return ideal >= 0 ? ideal : Math.min(1, levels.length - 1);
  }

  private resolveFirstVideoGate(): void {
    if (this.resolveFirstVideoReady) {
      const resolve = this.resolveFirstVideoReady;
      this.resolveFirstVideoReady = null;
      this.firstVideoReadyPromise = null;
      resolve();
    }
  }

  private async fetchManifest(url: string, signal: AbortSignal, gen: number): Promise<ParsedHlsManifest> {
    const { response } = await fetchWithCorsFallback(url, signal, this.preferProxy);
    if (this.isStale(gen, signal)) {
      throw new DOMException('Aborted', 'AbortError');
    }
    const text = await response.text();
    if (this.isStale(gen, signal)) {
      throw new DOMException('Aborted', 'AbortError');
    }
    return parseHlsManifest(text, url);
  }

  private async startMediaPlaylist(
    playlistUrl: string,
    signal: AbortSignal,
    gen: number,
    preparsed?: ParsedHlsManifest,
    resumeAtTime?: number,
    audioPlaylistUrl?: string,
  ): Promise<void> {
    const hasSeparateAudio = Boolean(audioPlaylistUrl && audioPlaylistUrl !== playlistUrl);

    const videoManifestPromise = preparsed
      ? Promise.resolve(preparsed)
      : this.fetchManifest(playlistUrl, signal, gen);
    const audioManifestPromise = hasSeparateAudio && audioPlaylistUrl
      ? this.fetchManifest(audioPlaylistUrl, signal, gen).catch(() => null)
      : Promise.resolve(null);

    const [videoManifest, audioManifest] = await Promise.all([
      videoManifestPromise,
      audioManifestPromise,
    ]);
    if (this.isStale(gen, signal)) return;

    if (videoManifest.segments.length === 0) {
      throw new Error('La lista HLS no contiene segmentos reproducibles');
    }

    this.isLiveStream = !videoManifest.isEndList;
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

    const vTrack = createTrackState('video', playlistUrl);
    this.videoTrack = vTrack;

    let aTrack: TrackState | null = null;
    if (audioManifest && audioManifest.segments.length > 0 && audioPlaylistUrl) {
      aTrack = createTrackState('audio', audioPlaylistUrl);
      this.audioTrack = aTrack;
      this.firstVideoReadyPromise = new Promise<void>((resolve) => {
        this.resolveFirstVideoReady = resolve;
      });

      const level = this.activeLevelIndex >= 0 ? this.levels[this.activeLevelIndex] : undefined;
      const vInitCodec = resolveInitialTrackCodec('video', level?.codecs);
      const aInitCodec = resolveInitialTrackCodec('audio', level?.codecs);

      await this.ensureTrackSourceBuffer(vTrack, vInitCodec, signal, gen);
      if (this.isStale(gen, signal)) return;

      try {
        await this.ensureTrackSourceBuffer(aTrack, aInitCodec, signal, gen);
      } catch {
        aTrack.failed = true;
        this.audioTrack = null;
        aTrack = null;
        this.resolveFirstVideoGate();
      }
      if (this.isStale(gen, signal)) return;
    } else {
      this.audioTrack = null;
      this.firstVideoReadyPromise = null;
      this.resolveFirstVideoReady = null;
    }

    if (this.isLiveStream) {
      const windowCount = videoManifest.targetDuration <= 3 ? 4 : aTrack ? 3 : 2;
      const vStartIdx = Math.max(0, videoManifest.segments.length - windowCount);
      const initialVideoSegs = seedInitialLiveWindow(
        videoManifest.segments,
        vStartIdx,
        vTrack.cursor,
      );
      for (const seg of initialVideoSegs) {
        this.enqueueTrackSegmentIfNew(vTrack, seg);
      }
      this.scheduleTrackLivePoll(vTrack, videoManifest.targetDuration, signal, gen);

      if (aTrack && audioManifest) {
        const firstVideoSeq = videoManifest.segments[vStartIdx]?.sequence;
        let aStartIdx =
          firstVideoSeq !== undefined
            ? audioManifest.segments.findIndex((s) => s.sequence === firstVideoSeq)
            : -1;
        if (aStartIdx < 0) {
          aStartIdx = Math.max(0, audioManifest.segments.length - windowCount);
        }
        const initialAudioSegs = seedInitialLiveWindow(
          audioManifest.segments,
          aStartIdx,
          aTrack.cursor,
        );
        for (const seg of initialAudioSegs) {
          this.enqueueTrackSegmentIfNew(aTrack, seg);
        }
        this.scheduleTrackLivePoll(aTrack, audioManifest.targetDuration, signal, gen);
      }
    } else {
      let vStartIdx = 0;
      if (resumeAtTime && resumeAtTime > 0) {
        let acc = 0;
        for (let i = 0; i < videoManifest.segments.length; i++) {
          if (acc + videoManifest.segments[i].duration >= resumeAtTime) {
            vStartIdx = i;
            break;
          }
          acc += videoManifest.segments[i].duration;
        }
      }
      for (let i = vStartIdx; i < videoManifest.segments.length; i++) {
        this.enqueueTrackSegmentIfNew(vTrack, videoManifest.segments[i]);
      }

      if (aTrack && audioManifest) {
        let aStartIdx = 0;
        if (resumeAtTime && resumeAtTime > 0) {
          let acc = 0;
          for (let i = 0; i < audioManifest.segments.length; i++) {
            if (acc + audioManifest.segments[i].duration >= resumeAtTime) {
              aStartIdx = i;
              break;
            }
            acc += audioManifest.segments[i].duration;
          }
        }
        for (let i = aStartIdx; i < audioManifest.segments.length; i++) {
          this.enqueueTrackSegmentIfNew(aTrack, audioManifest.segments[i]);
        }
      }
    }

    this.attachStallMonitor(signal, gen);
    this.pumpTrackQueue(vTrack, signal, gen);
    if (aTrack) {
      this.pumpTrackQueue(aTrack, signal, gen);
    }

    this.bufferPumpTimer = window.setInterval(() => {
      if (!this.isStale(gen, signal)) {
        if (this.videoTrack) this.pumpTrackQueue(this.videoTrack, signal, gen);
        if (this.audioTrack && !this.audioTrack.failed) this.pumpTrackQueue(this.audioTrack, signal, gen);
        this.updateBufferTelemetry();
      }
    }, 300);
  }

  private enqueueTrackSegmentIfNew(track: TrackState, seg: HlsSegment): void {
    if (track.appendedSequences.has(seg.sequence)) return;
    if (track.pendingSegments.some((s) => s.sequence === seg.sequence && s.uri === seg.uri)) return;
    track.pendingSegments.push(seg);
  }

  private scheduleTrackLivePoll(
    track: TrackState,
    targetDuration: number,
    signal: AbortSignal,
    gen: number,
  ): void {
    const intervalMs = Math.max(1500, Math.min(5000, (targetDuration * 1000) / 2));
    let consecutiveFailures = 0;
    track.pollTimer = window.setInterval(async () => {
      if (this.isStale(gen, signal) || track.failed || track.pollInFlight) return;
      track.pollInFlight = true;
      try {
        const manifest = await this.fetchManifest(track.playlistUrl, signal, gen);
        if (this.isStale(gen, signal) || track.failed) return;
        consecutiveFailures = 0;
        const freshSegments = selectNewLiveSegments(manifest.segments, track.cursor);
        for (const seg of freshSegments) {
          if (!track.pendingSegments.some((s) => s.uri === seg.uri && s.sequence === seg.sequence)) {
            track.pendingSegments.push(seg);
          }
        }
        if (manifest.isEndList && track.kind === 'video') {
          this.isLiveStream = false;
          if (track.pollTimer !== null) {
            clearInterval(track.pollTimer);
            track.pollTimer = null;
          }
        }
        this.pumpTrackQueue(track, signal, gen);
      } catch (err) {
        consecutiveFailures++;
        if (track.kind === 'audio') {
          if (consecutiveFailures >= 3 && !track.hasAppended) {
            track.failed = true;
            if (track.pollTimer !== null) {
              clearInterval(track.pollTimer);
              track.pollTimer = null;
            }
          }
          return;
        }
        if (
          consecutiveFailures >= 4 &&
          !this.isStale(gen, signal) &&
          this.getBufferedAhead() === 0
        ) {
          this.clearTimers();
          const msg = err instanceof Error ? err.message : 'Señal interrumpida';
          this.emitStatus('error', msg);
        }
      } finally {
        track.pollInFlight = false;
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

  private pumpTrackQueue(track: TrackState, signal: AbortSignal, gen: number): void {
    if (this.isStale(gen, signal) || track.failed) return;
    if (this.video.error !== null) return;
    if (track.isAppending || track.pendingSegments.length === 0) return;

    const bufferedAhead = this.getTrackBufferedAhead(track);
    if (bufferedAhead > 14) return;

    const nextSeg = track.pendingSegments.shift()!;
    track.appendedSequences.add(nextSeg.sequence);
    track.isAppending = true;

    track.appendChain = track.appendChain
      .then(async () => {
        if (this.isStale(gen, signal) || track.failed || this.video.error !== null) return;
        await this.processAndAppendTrackSegment(track, nextSeg, signal, gen);
        track.consecutiveFailures = 0;
      })
      .catch(async (err) => {
        if (this.isStale(gen, signal)) return;
        track.consecutiveFailures++;
        if (track.kind === 'audio') {
          if (!track.hasAppended || track.consecutiveFailures >= 3) {
            track.failed = true;
          }
          if (!this.hasSeekedInitial && this.videoTrack?.hasAppended) {
            void this.maybeStartInitialPlayback(signal, gen);
          }
          return;
        }
        if (!track.retriedUris.has(nextSeg.uri) && track.consecutiveFailures <= 2) {
          track.retriedUris.add(nextSeg.uri);
          track.appendedSequences.delete(nextSeg.sequence);
          track.pendingSegments.unshift(nextSeg);
          await new Promise<void>((resolve) => setTimeout(resolve, 250));
          return;
        }
        if (this.isLiveStream && track.hasAppended && track.consecutiveFailures < 4) {
          return;
        }
        this.clearTimers();
        this.resolveFirstVideoGate();
        const msg = err instanceof Error ? err.message : 'Error decodificando segmento';
        this.emitStatus('error', msg);
      })
      .finally(() => {
        track.isAppending = false;
        if (
          !this.isStale(gen, signal) &&
          !track.failed &&
          this.video.error === null &&
          track.pendingSegments.length > 0 &&
          this.getTrackBufferedAhead(track) < 12
        ) {
          this.pumpTrackQueue(track, signal, gen);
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

  private async setTrackTimestampOffset(
    track: TrackState,
    offsetSec: number,
    signal: AbortSignal,
    gen: number,
  ): Promise<void> {
    const sb = track.sourceBuffer;
    if (
      this.isStale(gen, signal) ||
      !sb ||
      !this.mediaSource ||
      this.mediaSource.readyState !== 'open' ||
      this.video.error !== null
    ) {
      return;
    }

    if (sb.updating) {
      await new Promise<void>((resolve) => {
        const onDone = () => {
          signal.removeEventListener('abort', onDone);
          sb.removeEventListener('updateend', onDone);
          resolve();
        };
        signal.addEventListener('abort', onDone, { once: true });
        sb.addEventListener('updateend', onDone, { once: true });
      });
    }

    if (
      this.isStale(gen, signal) ||
      sb !== track.sourceBuffer ||
      !this.mediaSource ||
      this.mediaSource.readyState !== 'open' ||
      this.video.error !== null
    ) {
      return;
    }

    try {
      sb.timestampOffset = offsetSec;
      track.timestampOffset = offsetSec;
    } catch {
      // Ignore if MediaSource forbids offset change in current state
    }
  }

  private async alignTrackTimeline(
    track: TrackState,
    seg: HlsSegment,
    segStartSec: number | null,
    codecString: string,
    allowChangeType: boolean,
    signal: AbortSignal,
    gen: number,
    trackAdded = false,
  ): Promise<void> {
    if (track.kind === 'audio' && !track.hasAppended && this.firstVideoReadyPromise) {
      const waitTimeout = new Promise<void>((resolve) => setTimeout(resolve, 5000));
      await Promise.race([this.firstVideoReadyPromise, waitTimeout]);
      if (this.isStale(gen, signal) || track.failed || this.video.error !== null) return;
    }

    await this.ensureTrackSourceBuffer(track, codecString, signal, gen, allowChangeType, trackAdded);
    const sb = track.sourceBuffer;
    if (!sb || this.isStale(gen, signal) || this.video.error !== null) return;

    let desiredOffset = track.timestampOffset;

    if (!track.hasAppended) {
      track.initialBaseSec = segStartSec;
      if (
        track.kind === 'audio' &&
        segStartSec !== null &&
        this.videoTrack?.hasAppended &&
        this.videoTrack.initialBaseSec !== null
      ) {
        const videoEffectiveStart = this.videoTrack.initialBaseSec + this.videoTrack.timestampOffset;
        if (Math.abs(segStartSec - videoEffectiveStart) > 30) {
          desiredOffset = videoEffectiveStart - segStartSec;
        } else {
          desiredOffset = this.videoTrack.timestampOffset;
        }
      }
    } else if (sb.buffered.length > 0 && segStartSec !== null) {
      const trackBufferedEnd = sb.buffered.end(sb.buffered.length - 1);
      const projectedStart = segStartSec + track.timestampOffset;
      const isLargeJump = Math.abs(projectedStart - trackBufferedEnd) > 6;

      if (seg.discontinuity || isLargeJump) {
        const prevSync = this.lastDiscontinuitySync;
        if (
          prevSync &&
          Math.abs(prevSync.ptsSec - segStartSec) < 5 &&
          Math.abs(prevSync.anchorEnd - trackBufferedEnd) < 2
        ) {
          desiredOffset = prevSync.shift;
        } else {
          desiredOffset = trackBufferedEnd - segStartSec;
          this.lastDiscontinuitySync = {
            ptsSec: segStartSec,
            shift: desiredOffset,
            anchorEnd: trackBufferedEnd,
          };
        }
      }
    }

    if (Math.abs(desiredOffset - track.timestampOffset) > 0.001) {
      await this.setTrackTimestampOffset(track, desiredOffset, signal, gen);
    }
  }

  private async readResponseIntoArena(
    response: Response,
    engine: HlsWasmEngine,
    byteRange: HlsByteRange | undefined,
    signal: AbortSignal,
    gen: number,
  ): Promise<number | Uint8Array> {
    const maxInput = engine.getMaxInputSize();
    if (!response.body || (byteRange && response.status !== 206)) {
      const raw = new Uint8Array(await response.arrayBuffer());
      const sliced = sliceByteRangeIfFullResponse(raw, response.status, byteRange);
      if (sliced.byteLength <= maxInput) {
        engine.getInputBufferView(sliced.byteLength).set(sliced);
        return sliced.byteLength;
      }
      return sliced;
    }

    const contentLengthHeader = response.headers.get('content-length');
    const declaredLength = contentLengthHeader ? Number.parseInt(contentLengthHeader, 10) : 0;
    if (Number.isFinite(declaredLength) && declaredLength > maxInput) {
      await response.body.cancel().catch(() => {});
      return declaredLength;
    }

    const arenaView = engine.getInputBufferView(maxInput);
    const reader = response.body.getReader();
    let offset = 0;
    try {
      while (true) {
        if (this.isStale(gen, signal)) {
          await reader.cancel().catch(() => {});
          return 0;
        }
        const { done, value } = await reader.read();
        if (done) break;
        if (!value || value.byteLength === 0) continue;
        if (offset + value.byteLength > maxInput) {
          offset += value.byteLength;
          await reader.cancel().catch(() => {});
          return offset;
        }
        arenaView.set(value, offset);
        offset += value.byteLength;
      }
      return offset;
    } finally {
      reader.releaseLock();
    }
  }

  private async appendRemuxedTs(
    track: TrackState,
    tsInput: Uint8Array | number,
    seg: HlsSegment,
    signal: AbortSignal,
    gen: number,
  ): Promise<boolean> {
    const engine = track.kind === 'audio' ? await this.ensureAudioWasm() : await this.ensureWasm();
    if (this.isStale(gen, signal)) return false;

    if (seg.discontinuity && track.hasAppended) {
      engine.reset();
    }

    const inputByteLength = typeof tsInput === 'number' ? tsInput : tsInput.byteLength;
    const remuxed =
      typeof tsInput === 'number'
        ? engine.remuxTsFromArena(tsInput, true)
        : engine.remuxTsSegment(tsInput, true);
    const overflowMask = remuxed.stats.errorFlags & ~WasmErrorFlag.TsPacketLoss;
    if (overflowMask !== 0 && remuxed.stats.warnings.length > 0) {
      console.warn('[stream-wasm]', remuxed.stats.warnings.join('; '));
    }
    if (!remuxed.hasOutput || !remuxed.mediaSegment) {
      return false;
    }

    if (track.kind === 'video') {
      this.totalWasmPackets = remuxed.stats.processedPackets;
      this.totalWasmKeyframes = remuxed.stats.keyframeCount;
      if (remuxed.stats.width > 0 && remuxed.stats.height > 0) {
        this.lastVideoWidth = remuxed.stats.width;
        this.lastVideoHeight = remuxed.stats.height;
      }
    }
    if (remuxed.stats.sampleRate > 0) {
      this.lastAudioSampleRate = remuxed.stats.sampleRate;
    }

    const segStartSec =
      Number.isFinite(remuxed.stats.firstPtsMs) && remuxed.stats.firstPtsMs >= 0
        ? remuxed.stats.firstPtsMs / 1000
        : null;

    await this.alignTrackTimeline(
      track,
      seg,
      segStartSec,
      remuxed.codecString,
      Boolean(remuxed.initSegment),
      signal,
      gen,
      remuxed.stats.trackAdded,
    );
    if (remuxed.initSegment) {
      await this.appendToTrackBuffer(track, remuxed.initSegment, signal, gen);
    }
    await this.appendToTrackBuffer(track, remuxed.mediaSegment, signal, gen);

    if (track.kind === 'video') {
      this.isSingleTrackAudioOnly =
        !this.audioTrack && remuxed.stats.videoPid < 0 && remuxed.stats.audioPid >= 0;
      const level = this.activeLevelIndex >= 0 ? this.levels[this.activeLevelIndex] : undefined;
      const bitrateKbps =
        level && level.bandwidth > 0
          ? Math.round(level.bandwidth / 1000)
          : Math.round((inputByteLength * 8) / Math.max(0.5, seg.duration) / 1000);
      this.lastEngineMode = 'wasm-mse';
      this.lastBitrateKbps = bitrateKbps;
    }

    this.emitCombinedTelemetry();
    return true;
  }

  private async processAndAppendTrackSegment(
    track: TrackState,
    seg: HlsSegment,
    signal: AbortSignal,
    gen: number,
  ): Promise<void> {
    if (this.isStale(gen, signal) || track.failed || this.video.error !== null) return;
    if (!this.mediaSource || this.mediaSource.readyState !== 'open') return;

    const cleanSegUri = seg.uri.split('?')[0].toLowerCase();
    const isCmaf = Boolean(seg.mapUri) || cleanSegUri.endsWith('.m4s') || cleanSegUri.endsWith('.mp4');
    const isRawAac = cleanSegUri.endsWith('.aac') || cleanSegUri.endsWith('.aacp');
    let appended = false;

    if (isCmaf) {
      if (seg.discontinuity) {
        track.lastInitUri = null;
        track.lastInitCodecString = '';
      }
      let initBytes: Uint8Array | null = null;
      const mapCacheKey = seg.mapByteRange
        ? `${seg.mapUri || ''}#${seg.mapByteRange.offset ?? 0}:${seg.mapByteRange.length}`
        : seg.mapUri || '';
      if (seg.mapUri && mapCacheKey !== track.lastInitUri) {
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
        track.lastInitUri = mapCacheKey;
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

      if (!initBytes && !track.lastInitUri && looksLikeMpegTs(mediaBytes)) {
        appended = await this.appendRemuxedTs(track, mediaBytes, seg, signal, gen);
      } else {
        const level = this.activeLevelIndex >= 0 ? this.levels[this.activeLevelIndex] : undefined;
        let codec: string;
        if (initBytes) {
          const mp4Info = inspectMp4Init(initBytes);
          if (mp4Info) {
            track.timescale =
              track.kind === 'audio'
                ? (mp4Info.audioTimescale ?? mp4Info.videoTimescale ?? 48000)
                : (mp4Info.videoTimescale ?? mp4Info.audioTimescale ?? 90000);
          }
          codec = resolveCmafCodecString(initBytes, level?.codecs);
          track.lastInitCodecString = codec;
        } else {
          codec =
            track.lastInitCodecString ||
            track.currentCodecString ||
            resolveCmafCodecString(null, level?.codecs);
        }

        const segStartSec = inspectMp4FragmentBaseTimeSec(mediaBytes, track.timescale);
        await this.alignTrackTimeline(
          track,
          seg,
          segStartSec,
          codec,
          Boolean(initBytes),
          signal,
          gen,
        );
        if (initBytes) {
          await this.appendToTrackBuffer(track, initBytes, signal, gen);
        }
        await this.appendToTrackBuffer(track, mediaBytes, signal, gen);
        appended = true;

        if (track.kind === 'video') {
          this.isSingleTrackAudioOnly = false;
          this.lastEngineMode = 'fmp4-mse';
          this.lastBitrateKbps = level ? Math.round(level.bandwidth / 1000) : 0;
          if (level?.width && level?.height) {
            this.lastVideoWidth = level.width;
            this.lastVideoHeight = level.height;
          }
        }
        this.emitCombinedTelemetry();
      }
    } else if (isRawAac) {
      const engine = track.kind === 'audio' ? await this.ensureAudioWasm() : await this.ensureWasm();
      const { response } = await fetchWithCorsFallback(seg.uri, signal, this.preferProxy);
      if (this.isStale(gen, signal)) return;

      const isEncrypted = Boolean(seg.key && seg.key.method !== 'NONE');
      let aacInputLen = 0;
      let remuxed;
      if (isEncrypted) {
        const rawAac = new Uint8Array(await response.arrayBuffer());
        const aacBytes = await this.maybeDecryptSegment(rawAac, seg.key, seg.sequence, signal, gen);
        if (this.isStale(gen, signal)) return;
        if (seg.discontinuity && track.hasAppended) {
          engine.reset();
        }
        aacInputLen = aacBytes.byteLength;
        remuxed = engine.remuxAacSegment(aacBytes, true);
      } else {
        const loaded = await this.readResponseIntoArena(response, engine, undefined, signal, gen);
        if (this.isStale(gen, signal)) return;
        if (seg.discontinuity && track.hasAppended) {
          engine.reset();
        }
        if (typeof loaded === 'number') {
          aacInputLen = loaded;
          remuxed = engine.remuxAacFromArena(loaded, true);
        } else {
          aacInputLen = loaded.byteLength;
          remuxed = engine.remuxAacSegment(loaded, true);
        }
      }

      if (remuxed.hasOutput && remuxed.mediaSegment) {
        if (remuxed.stats.sampleRate > 0) {
          this.lastAudioSampleRate = remuxed.stats.sampleRate;
        }
        const segStartSec =
          Number.isFinite(remuxed.stats.firstPtsMs) && remuxed.stats.firstPtsMs >= 0
            ? remuxed.stats.firstPtsMs / 1000
            : null;

        await this.alignTrackTimeline(
          track,
          seg,
          segStartSec,
          remuxed.codecString,
          Boolean(remuxed.initSegment),
          signal,
          gen,
        );
        if (remuxed.initSegment) {
          await this.appendToTrackBuffer(track, remuxed.initSegment, signal, gen);
        }
        await this.appendToTrackBuffer(track, remuxed.mediaSegment, signal, gen);
        appended = true;

        if (!this.audioTrack && track.kind === 'video') {
          this.isSingleTrackAudioOnly = true;
          this.lastEngineMode = 'wasm-aac';
          this.lastBitrateKbps = Math.round((aacInputLen * 8) / Math.max(0.5, seg.duration) / 1000);
        }
        this.emitCombinedTelemetry();
      }
    } else {
      const { response } = await fetchWithCorsFallback(
        seg.uri,
        signal,
        this.preferProxy,
        10000,
        seg.byteRange,
      );
      if (this.isStale(gen, signal)) return;

      const isEncrypted = Boolean(seg.key && seg.key.method !== 'NONE');
      if (isEncrypted) {
        const rawTs = new Uint8Array(await response.arrayBuffer());
        const slicedTs = sliceByteRangeIfFullResponse(rawTs, response.status, seg.byteRange);
        const tsBytes = await this.maybeDecryptSegment(slicedTs, seg.key, seg.sequence, signal, gen);
        if (this.isStale(gen, signal)) return;
        appended = await this.appendRemuxedTs(track, tsBytes, seg, signal, gen);
      } else {
        const engine = track.kind === 'audio' ? await this.ensureAudioWasm() : await this.ensureWasm();
        if (this.isStale(gen, signal)) return;
        const tsInput = await this.readResponseIntoArena(response, engine, seg.byteRange, signal, gen);
        if (this.isStale(gen, signal)) return;
        appended = await this.appendRemuxedTs(track, tsInput, seg, signal, gen);
      }
    }

    if (this.isStale(gen, signal) || this.video.error !== null) return;

    if (appended) {
      track.hasAppended = true;
      track.appendedCount++;
      if (track.kind === 'video') {
        this.resolveFirstVideoGate();
      }
    }

    if (!this.hasSeekedInitial) {
      await this.maybeStartInitialPlayback(signal, gen);
    }

    await this.pruneOldBuffer(track, signal, gen);

    if (!this.isStale(gen, signal) && !this.isLiveStream && this.mediaSource?.readyState === 'open') {
      const tracks = this.getActiveTracks().filter((t) => !t.failed);
      const allDrained =
        tracks.length > 0 &&
        tracks.every(
          (t) =>
            t.pendingSegments.length === 0 &&
            (t === track || !t.isAppending) &&
            !t.sourceBuffer?.updating,
        );
      if (allDrained) {
        try {
          this.mediaSource.endOfStream();
        } catch {
          // Ignore if already ended
        }
      }
    }
  }

  private emitCombinedTelemetry(): void {
    const vTokens = this.videoTrack ? extractCodecTokens(this.videoTrack.currentCodecString) : [];
    const aTokens =
      this.audioTrack && !this.audioTrack.failed
        ? extractCodecTokens(this.audioTrack.currentCodecString)
        : [];
    const combinedTokens = [...vTokens];
    for (const tok of aTokens) {
      if (!combinedTokens.includes(tok)) combinedTokens.push(tok);
    }

    const level = this.activeLevelIndex >= 0 ? this.levels[this.activeLevelIndex] : undefined;
    const isAudioOnly = this.isSingleTrackAudioOnly && !this.audioTrack;

    let videoCodec: string;
    if (isAudioOnly) {
      videoCodec = `AAC (${Math.max(8, Math.round(this.lastAudioSampleRate / 1000))} kHz)`;
    } else if (combinedTokens.length > 0) {
      videoCodec = formatStreamCodecLabel(combinedTokens.join(','), 'H.264 · AAC');
    } else {
      videoCodec = 'H.264 · AAC';
    }

    let resolution = 'Solo audio';
    if (!isAudioOnly) {
      if (this.lastVideoWidth > 0 && this.lastVideoHeight > 0) {
        resolution = `${this.lastVideoWidth}×${this.lastVideoHeight}`;
      } else if (this.video.videoWidth > 0 && this.video.videoHeight > 0) {
        resolution = `${this.video.videoWidth}×${this.video.videoHeight}`;
      } else if (level?.width && level?.height) {
        resolution = `${level.width}×${level.height}`;
      } else if (level?.height) {
        resolution = `${level.height}p`;
      } else {
        resolution = 'Auto';
      }
    }

    this.callbacks.onTelemetry({
      engineMode: this.lastEngineMode,
      videoCodec,
      resolution,
      bitrateKbps: this.lastBitrateKbps,
      bufferSeconds: this.getBufferedAhead(),
      wasmPackets: this.totalWasmPackets,
      wasmKeyframes: this.totalWasmKeyframes,
      isAudioOnly,
    });
  }

  private getCommonBufferedWindow(): { start: number; end: number } | null {
    const vSb = this.videoTrack?.sourceBuffer;
    const aSb = this.audioTrack && !this.audioTrack.failed ? this.audioTrack.sourceBuffer : null;

    if (vSb && aSb) {
      const vBuf = vSb.buffered;
      const aBuf = aSb.buffered;
      for (let i = 0; i < vBuf.length; i++) {
        for (let j = 0; j < aBuf.length; j++) {
          const overlapStart = Math.max(vBuf.start(i), aBuf.start(j));
          const overlapEnd = Math.min(vBuf.end(i), aBuf.end(j));
          if (overlapEnd - overlapStart > 0.25) {
            return { start: overlapStart, end: overlapEnd };
          }
        }
      }
      if ((this.videoTrack?.appendedCount ?? 0) < 2 || (this.audioTrack?.appendedCount ?? 0) < 2) {
        return null;
      }
    }

    if (this.video.buffered.length === 0) return null;
    return {
      start: this.video.buffered.start(0),
      end: this.video.buffered.end(this.video.buffered.length - 1),
    };
  }

  private async maybeStartInitialPlayback(signal: AbortSignal, gen: number): Promise<void> {
    if (this.hasSeekedInitial || this.isStale(gen, signal) || this.video.error !== null) return;
    if (!this.videoTrack?.hasAppended) return;
    if (this.audioTrack && !this.audioTrack.failed && !this.audioTrack.hasAppended) return;

    const window = this.getCommonBufferedWindow();
    if (!window) return;

    const { start, end } = window;
    if (
      this.pendingResumeTime !== null &&
      this.pendingResumeTime >= start &&
      this.pendingResumeTime <= end
    ) {
      this.video.currentTime = this.pendingResumeTime;
    } else if (
      this.video.currentTime < start ||
      this.video.currentTime > end ||
      Math.abs(this.video.currentTime - start) > 30
    ) {
      this.video.currentTime = Math.min(end, start + 0.05);
    }

    this.pendingResumeTime = null;
    this.hasSeekedInitial = true;
    await this.tryPlay(signal, gen);
  }

  private async ensureTrackSourceBuffer(
    track: TrackState,
    codecString: string,
    signal: AbortSignal,
    gen: number,
    allowChangeType = false,
    trackAdded = false,
  ): Promise<void> {
    if (this.isStale(gen, signal) || this.video.error !== null) return;
    if (!this.mediaSource || this.mediaSource.readyState !== 'open') return;

    if (track.sourceBuffer) {
      const needsTypeUpdate =
        allowChangeType &&
        Boolean(codecString) &&
        codecString.toLowerCase() !== track.currentCodecString.toLowerCase();

      if (needsTypeUpdate || trackAdded) {
        const sb = track.sourceBuffer as SourceBuffer & { changeType?: (t: string) => void };
        if (sb.updating) {
          await new Promise<void>((resolve) => {
            sb.addEventListener('updateend', () => resolve(), { once: true });
          });
        }
        if (this.isStale(gen, signal) || sb !== track.sourceBuffer || this.video.error !== null) return;

        let changed = false;
        if (
          codecString &&
          MediaSource.isTypeSupported(codecString) &&
          typeof sb.changeType === 'function'
        ) {
          try {
            sb.changeType(codecString);
            track.currentCodecString = codecString;
            changed = true;
          } catch {
            changed = false;
          }
        }

        // Si el navegador rechaza changeType (ej. audio/mp4 -> video/mp4 al aparecer pista nueva), recrear SourceBuffer/MediaSource
        if (!changed && (trackAdded || needsTypeUpdate)) {
          const prevContainer = track.currentCodecString.split(';')[0].trim().toLowerCase();
          const nextContainer = codecString.split(';')[0].trim().toLowerCase();
          if (trackAdded || (nextContainer && prevContainer && prevContainer !== nextContainer)) {
            let recreated = false;
            if (this.mediaSource && this.mediaSource.readyState === 'open') {
              try {
                this.mediaSource.removeSourceBuffer(sb);
                track.sourceBuffer = null;
                const nextChosen = MediaSource.isTypeSupported(codecString)
                  ? codecString
                  : track.currentCodecString;
                track.currentCodecString = nextChosen;
                track.sourceBuffer = this.mediaSource.addSourceBuffer(nextChosen);
                track.hasAppended = false;
                recreated = true;
              } catch {
                track.sourceBuffer = null;
              }
            }
            if (!recreated) {
              await this.initMediaSource(signal, gen);
              if (this.isStale(gen, signal) || !this.mediaSource || this.mediaSource.readyState !== 'open') {
                return;
              }
              track.sourceBuffer = null;
              track.hasAppended = false;
              this.hasSeekedInitial = false;
            } else {
              return;
            }
          }
        } else {
          return;
        }
      } else {
        return;
      }
    }

    const candidates =
      track.kind === 'audio'
        ? [codecString, 'audio/mp4; codecs="mp4a.40.2"', 'audio/mp4; codecs="mp4a.40.5"']
        : [
            codecString,
            'video/mp4; codecs="avc1.640028,mp4a.40.2"',
            'video/mp4; codecs="avc1.42E01E,mp4a.40.2"',
            'video/mp4; codecs="avc1.4d4028"',
            'video/mp4; codecs="avc1.42E01E"',
            'video/mp4; codecs="mp4a.40.2"',
          ];

    const chosen = candidates.find((c) => MediaSource.isTypeSupported(c)) ?? candidates[1];
    track.currentCodecString = chosen;
    track.sourceBuffer = this.mediaSource.addSourceBuffer(chosen);
  }

  private async appendToTrackBuffer(
    track: TrackState,
    bytes: Uint8Array,
    signal: AbortSignal,
    gen: number,
    retried = false,
  ): Promise<void> {
    const sb = track.sourceBuffer;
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
          if (this.isStale(gen, signal) || sb !== track.sourceBuffer) {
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
            reject(new Error(`Error en SourceBuffer (${track.currentCodecString})`));
          };

          signal.addEventListener('abort', onAbort, { once: true });
          sb.addEventListener('updateend', onUpdateEnd, { once: true });
          sb.addEventListener('error', onError, { once: true });
          try {
            const isShared =
              typeof SharedArrayBuffer !== 'undefined' && bytes.buffer instanceof SharedArrayBuffer;
            const payload = isShared ? bytes.slice() : (bytes as Uint8Array<ArrayBuffer>);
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
        await this.appendToTrackBuffer(track, bytes, signal, gen, true);
        return;
      }
      throw err;
    }
  }

  private async removeTrackRange(
    track: TrackState,
    start: number,
    end: number,
    signal: AbortSignal,
    gen: number,
  ): Promise<void> {
    const sb = track.sourceBuffer;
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
          sb !== track.sourceBuffer ||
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
    const cur = this.video.currentTime;
    for (const track of this.getActiveTracks()) {
      const sb = track.sourceBuffer;
      if (!sb || sb.buffered.length === 0 || this.isStale(gen, signal)) continue;
      const start = sb.buffered.start(0);
      if (cur - 2 > start) {
        await this.removeTrackRange(track, start, cur - 2, signal, gen);
      }
      if (!this.isStale(gen, signal) && sb.buffered.length > 0) {
        const lastEnd = sb.buffered.end(sb.buffered.length - 1);
        if (lastEnd > cur + 6) {
          await this.removeTrackRange(track, cur + 6, lastEnd, signal, gen);
        }
      }
    }
  }

  private async pruneOldBuffer(track: TrackState, signal: AbortSignal, gen: number): Promise<void> {
    const sb = track.sourceBuffer;
    if (
      this.isStale(gen, signal) ||
      !sb ||
      sb.updating ||
      this.video.error !== null ||
      sb.buffered.length === 0
    ) {
      return;
    }
    const cur = this.video.currentTime;
    const start = sb.buffered.start(0);
    const pruneTo = cur - 10;
    if (pruneTo > start + 4) {
      await this.removeTrackRange(track, start, pruneTo, signal, gen);
    } else if (sb.buffered.length > 1) {
      const firstEnd = sb.buffered.end(0);
      if (firstEnd < cur - 4) {
        await this.removeTrackRange(track, start, firstEnd, signal, gen);
      }
    }
  }

  private readTimeRanges(buf: TimeRanges): BufferedTimeRange[] {
    const out: BufferedTimeRange[] = [];
    for (let i = 0; i < buf.length; i++) {
      out.push({ start: buf.start(i), end: buf.end(i) });
    }
    return out;
  }

  private getTrackBufferedAhead(track: TrackState): number {
    const sb = track.sourceBuffer;
    if (!sb || sb.buffered.length === 0) return 0;
    return computeBufferedAhead(this.readTimeRanges(sb.buffered), this.video.currentTime);
  }

  private getBufferedAhead(): number {
    if (this.video.buffered.length === 0) return 0;
    return computeBufferedAhead(this.readTimeRanges(this.video.buffered), this.video.currentTime);
  }

  private attachStallMonitor(signal: AbortSignal, gen: number): void {
    if (this.stallMonitorHandler) {
      this.video.removeEventListener('waiting', this.stallMonitorHandler);
      this.video.removeEventListener('stalled', this.stallMonitorHandler);
      this.stallMonitorHandler = null;
    }
    const handler = () => {
      if (this.isStale(gen, signal)) return;
      this.updateBufferTelemetry();
    };
    this.stallMonitorHandler = handler;
    this.video.addEventListener('waiting', handler);
    this.video.addEventListener('stalled', handler);
  }

  private updateBufferTelemetry(): void {
    if (this.video.error !== null) return;
    if (this.video.buffered.length === 0) return;

    const now = Date.now();
    const cur = this.video.currentTime;
    if (this.video.paused || this.lastPlaybackTime < 0 || Math.abs(cur - this.lastPlaybackTime) > 0.02) {
      this.lastPlaybackTime = cur;
      this.lastPlaybackProgressAt = now;
    }

    const ranges = this.readTimeRanges(this.video.buffered);
    const stalledMs = this.video.paused ? 0 : Math.max(0, now - this.lastPlaybackProgressAt);
    const jumpTarget = findGapJumpTarget(
      ranges,
      cur,
      this.video.readyState,
      this.video.paused,
      stalledMs,
    );

    if (jumpTarget !== null && now - this.lastStallRecoveryAt >= 600) {
      this.lastStallRecoveryAt = now;
      this.lastPlaybackProgressAt = now;
      this.lastPlaybackTime = jumpTarget;
      this.video.currentTime = jumpTarget;
      if (!this.video.paused && this.video.readyState >= 3) {
        this.emitStatus('playing');
      }
    }

    const end = ranges[ranges.length - 1].end;
    const atEdge = end - this.video.currentTime < 12;
    this.callbacks.onLiveState(this.isLiveStream, atEdge);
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
    for (const track of this.getActiveTracks()) {
      if (track.pollTimer !== null) {
        clearInterval(track.pollTimer);
        track.pollTimer = null;
      }
    }
    if (this.bufferPumpTimer !== null) {
      clearInterval(this.bufferPumpTimer);
      this.bufferPumpTimer = null;
    }
  }

  private teardownMseOnly(): void {
    const tracks = this.getActiveTracks();
    const sbs = tracks.map((t) => {
      const sb = t.sourceBuffer;
      t.sourceBuffer = null;
      return sb;
    });
    const ms = this.mediaSource;
    const objUrl = this.objectUrl;

    this.mediaSource = null;
    this.objectUrl = null;

    if (ms && ms.readyState === 'open') {
      for (const sb of sbs) {
        if (!sb) continue;
        try {
          if (sb.updating) sb.abort();
          ms.removeSourceBuffer(sb);
        } catch {
          // Ignore
        }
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
    if (this.stallMonitorHandler) {
      this.video.removeEventListener('waiting', this.stallMonitorHandler);
      this.video.removeEventListener('stalled', this.stallMonitorHandler);
      this.stallMonitorHandler = null;
    }
    this.clearTimers();
    this.resolveFirstVideoGate();
    this.teardownMseOnly();
    this.videoTrack = null;
    this.audioTrack = null;
    this.lastDiscontinuitySync = null;
    this.lastPlaybackTime = -1;
    this.lastPlaybackProgressAt = 0;
    this.lastStallRecoveryAt = 0;
    this.wasmEngine?.reset();
    this.audioWasmEngine?.reset();
    this.video.removeAttribute('src');
    this.video.load();
  }

  destroy(): void {
    this.destroyed = true;
    this.teardownPlayback();
    this.aesKeyCache.clear();
  }
}
