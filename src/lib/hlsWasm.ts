// TypeScript wrapper para el Arena zero-alloc de AssemblyScript (public/wasm/hls-engine.wasm)

const IN_BYTE_LENGTH = 0;
const IN_MODE_FLAGS = 4;

const OUT_HAS_OUTPUT = 0;
const OUT_INIT_LEN = 4;
const OUT_MEDIA_LEN = 8;
const OUT_VIDEO_PID = 12;
const OUT_AUDIO_PID = 16;
const OUT_WIDTH = 20;
const OUT_HEIGHT = 24;
const OUT_SAMPLE_RATE = 28;
const OUT_CHANNELS = 32;
const OUT_PACKETS = 36;
const OUT_KEYFRAMES = 40;
const OUT_AVC_CODEC = 44;
const OUT_AUDIO_PROFILE = 48;
const OUT_LAST_PTS_MS = 56;
const OUT_FIRST_PTS_MS = 64;

export interface WasmRemuxStats {
  videoPid: number;
  audioPid: number;
  width: number;
  height: number;
  sampleRate: number;
  channels: number;
  processedPackets: number;
  keyframeCount: number;
  firstPtsMs: number;
  lastPtsMs: number;
  avcCodecHex: string;
  audioProfile: number;
  throughputKbps: number;
}

export interface WasmRemuxResult {
  hasOutput: boolean;
  initSegment: Uint8Array | null;
  mediaSegment: Uint8Array | null;
  codecString: string;
  stats: WasmRemuxStats;
}

interface HlsWasmExports extends WebAssembly.Exports {
  memory: WebAssembly.Memory;
  getParamInPtr(): number;
  getParamOutPtr(): number;
  getInputPtr(): number;
  getMaxInputSize(): number;
  getSpectrumOutPtr(): number;
  getInitSegmentPtr(): number;
  getInitSegmentLen(): number;
  getMediaSegmentPtr(): number;
  getMediaSegmentLen(): number;
  resetState(): void;
  secure_wipe(): void;
  crc32(ptr: number, len: number): number;
  computeThroughputKbps(bytes: number, durationMs: number): number;
  runRemuxFromParams(): number;
  remuxTsSegment(byteLength: number): number;
  remuxAacSegment(byteLength: number): number;
  computeSpectrumBars(fftBinCount: number, outBarCount: number): void;
}

function getDefaultWasmUrl(): string {
  const base =
    (typeof import.meta !== 'undefined' &&
      (import.meta as { env?: { BASE_URL?: string } }).env?.BASE_URL) ||
    '/';
  return `${base.endsWith('/') ? base : `${base}/`}wasm/hls-engine.wasm`;
}

function resolveRemuxCodecString(
  hasVideo: boolean,
  hasAudio: boolean,
  avcHex: string,
  audioProfile: number,
): string {
  const codecs: string[] = [];
  if (hasVideo) {
    codecs.push(`avc1.${avcHex}`);
  }
  if (hasAudio) {
    codecs.push(`mp4a.40.${audioProfile > 0 ? audioProfile : 2}`);
  }
  if (codecs.length === 0) {
    return 'video/mp4; codecs="avc1.42E01E,mp4a.40.2"';
  }
  const container = hasVideo || !hasAudio ? 'video/mp4' : 'audio/mp4';
  return `${container}; codecs="${codecs.join(',')}"`;
}

const moduleCache = new Map<string, Promise<WebAssembly.Module>>();

async function compileWasmFromUrl(url: string): Promise<WebAssembly.Module> {
  const existing = moduleCache.get(url);
  if (existing) return existing;

  const promise = (async () => {
    const response = await fetch(url);
    if (!response.ok) {
      throw new Error(`No se pudo cargar el módulo WebAssembly (${response.status})`);
    }
    if (typeof WebAssembly.compileStreaming === 'function') {
      try {
        return await WebAssembly.compileStreaming(response.clone());
      } catch {
        // Fallback when MIME type is not application/wasm
      }
    }
    const bytes = await response.arrayBuffer();
    return await WebAssembly.compile(bytes);
  })().catch((err) => {
    moduleCache.delete(url);
    throw err;
  });

  moduleCache.set(url, promise);
  return promise;
}

export class HlsWasmEngine {
  private readonly exports: HlsWasmExports;
  private readonly paramInPtr: number;
  private readonly paramOutPtr: number;
  private readonly inputPtr: number;
  private readonly maxInputSize: number;
  private readonly spectrumOutPtr: number;
  private readonly initPtr: number;
  private readonly mediaPtr: number;

  private cachedBuffer: ArrayBufferLike | null = null;
  private memU8!: Uint8Array;
  private memView!: DataView;

  private constructor(instance: WebAssembly.Instance) {
    this.exports = instance.exports as HlsWasmExports;
    this.paramInPtr = this.exports.getParamInPtr();
    this.paramOutPtr = this.exports.getParamOutPtr();
    this.inputPtr = this.exports.getInputPtr();
    this.maxInputSize = this.exports.getMaxInputSize();
    this.spectrumOutPtr = this.exports.getSpectrumOutPtr();
    this.initPtr = this.exports.getInitSegmentPtr();
    this.mediaPtr = this.exports.getMediaSegmentPtr();
    this.refreshViews();
  }

  private refreshViews(): void {
    const buf = this.exports.memory.buffer;
    if (this.cachedBuffer !== buf) {
      this.cachedBuffer = buf;
      this.memU8 = new Uint8Array(buf);
      this.memView = new DataView(buf);
    }
  }

  private validateInputLength(byteLength: number): void {
    if (byteLength > this.maxInputSize) {
      throw new Error(`Segmento excede capacidad estática del Arena WASM (${this.maxInputSize} B)`);
    }
  }

  static async create(
    wasmUrlOrBytes: string | ArrayBuffer | Uint8Array = getDefaultWasmUrl(),
  ): Promise<HlsWasmEngine> {
    const imports: WebAssembly.Imports = {
      env: {
        abort(_msg: number, _file: number, line: number, col: number) {
          throw new Error(`WASM abort at ${line}:${col}`);
        },
      },
    };

    let instance: WebAssembly.Instance;

    if (typeof wasmUrlOrBytes === 'string') {
      const mod = await compileWasmFromUrl(wasmUrlOrBytes);
      instance = await WebAssembly.instantiate(mod, imports);
    } else if (wasmUrlOrBytes instanceof Uint8Array) {
      const copy = new Uint8Array(wasmUrlOrBytes.byteLength);
      copy.set(wasmUrlOrBytes);
      const result = await WebAssembly.instantiate(copy.buffer, imports);
      instance = result.instance;
    } else {
      const result = await WebAssembly.instantiate(wasmUrlOrBytes, imports);
      instance = result.instance;
    }

    return new HlsWasmEngine(instance);
  }

  reset(): void {
    this.exports.resetState();
  }

  secureWipe(): void {
    this.exports.secure_wipe();
  }

  crc32(data: Uint8Array): number {
    this.validateInputLength(data.byteLength);
    this.refreshViews();
    this.memU8.set(data, this.inputPtr);
    return this.exports.crc32(this.inputPtr, data.byteLength) >>> 0;
  }

  computeThroughputKbps(bytes: number, durationMs: number): number {
    return this.exports.computeThroughputKbps(bytes, durationMs);
  }

  computeSpectrumBars(fftBins: Uint8Array, barCount = 32, out?: Float32Array): Float32Array {
    const bars = Math.max(1, Math.min(64, barCount));
    const count = Math.min(fftBins.byteLength, this.maxInputSize);
    this.refreshViews();
    this.memU8.set(count === fftBins.byteLength ? fftBins : fftBins.subarray(0, count), this.inputPtr);
    this.exports.computeSpectrumBars(count, bars);
    const src = new Float32Array(this.cachedBuffer!, this.spectrumOutPtr, bars);
    if (out && out.length >= bars) {
      out.set(src);
      return out;
    }
    return src.slice();
  }

  remuxTsSegment(tsBytes: Uint8Array): WasmRemuxResult {
    return this.remuxWithMode(tsBytes, 0);
  }

  remuxAacSegment(aacBytes: Uint8Array): WasmRemuxResult {
    return this.remuxWithMode(aacBytes, 1);
  }

  private remuxWithMode(bytes: Uint8Array, mode: 0 | 1): WasmRemuxResult {
    this.validateInputLength(bytes.byteLength);

    const t0 = typeof performance !== 'undefined' ? performance.now() : Date.now();
    this.refreshViews();
    this.memU8.set(bytes, this.inputPtr);

    this.memView.setInt32(this.paramInPtr + IN_BYTE_LENGTH, bytes.byteLength, true);
    this.memView.setInt32(this.paramInPtr + IN_MODE_FLAGS, mode, true);

    const produced = this.exports.runRemuxFromParams();
    const elapsedMs = Math.max(
      0.1,
      (typeof performance !== 'undefined' ? performance.now() : Date.now()) - t0,
    );

    this.refreshViews();
    const view = this.memView;
    const mem = this.memU8;
    const base = this.paramOutPtr;

    const hasOutput = view.getInt32(base + OUT_HAS_OUTPUT, true) === 1 && produced === 1;
    const initLen = view.getInt32(base + OUT_INIT_LEN, true);
    const mediaLen = view.getInt32(base + OUT_MEDIA_LEN, true);

    const initSegment = initLen > 0 ? mem.slice(this.initPtr, this.initPtr + initLen) : null;
    const mediaSegment = hasOutput && mediaLen > 0 ? mem.slice(this.mediaPtr, this.mediaPtr + mediaLen) : null;

    const videoPid = view.getInt32(base + OUT_VIDEO_PID, true);
    const audioPid = view.getInt32(base + OUT_AUDIO_PID, true);
    const width = view.getInt32(base + OUT_WIDTH, true);
    const height = view.getInt32(base + OUT_HEIGHT, true);
    const sampleRate = view.getInt32(base + OUT_SAMPLE_RATE, true);
    const channels = view.getInt32(base + OUT_CHANNELS, true);
    const processedPackets = view.getInt32(base + OUT_PACKETS, true);
    const keyframeCount = view.getInt32(base + OUT_KEYFRAMES, true);
    const avcCode = view.getInt32(base + OUT_AVC_CODEC, true) >>> 0;
    const audioProfile = view.getInt32(base + OUT_AUDIO_PROFILE, true);
    const lastPtsMs = view.getFloat64(base + OUT_LAST_PTS_MS, true);
    const firstPtsMs = view.getFloat64(base + OUT_FIRST_PTS_MS, true);

    const avcHex = (avcCode > 0 ? avcCode : 0x42e01e).toString(16).padStart(6, '0').toUpperCase();
    const hasVideoTrack = videoPid >= 0 && width > 0;
    const hasAudioTrack = audioPid >= 0;
    const codecString = resolveRemuxCodecString(hasVideoTrack, hasAudioTrack, avcHex, audioProfile);

    return {
      hasOutput: hasOutput && mediaSegment !== null,
      initSegment,
      mediaSegment,
      codecString,
      stats: {
        videoPid,
        audioPid,
        width,
        height,
        sampleRate,
        channels,
        processedPackets,
        keyframeCount,
        firstPtsMs,
        lastPtsMs,
        avcCodecHex: avcHex,
        audioProfile,
        throughputKbps: this.computeThroughputKbps(bytes.byteLength, elapsedMs),
      },
    };
  }
}
