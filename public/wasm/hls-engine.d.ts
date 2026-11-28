declare namespace __AdaptedExports {
  /** Exported memory */
  export const memory: WebAssembly.Memory;
  /**
   * assembly/index/getParamInPtr
   * @returns `usize`
   */
  export function getParamInPtr(): number;
  /**
   * assembly/index/getParamOutPtr
   * @returns `usize`
   */
  export function getParamOutPtr(): number;
  /**
   * assembly/index/getInputPtr
   * @returns `usize`
   */
  export function getInputPtr(): number;
  /**
   * assembly/index/getMaxInputSize
   * @returns `i32`
   */
  export function getMaxInputSize(): number;
  /**
   * assembly/index/getSpectrumInPtr
   * @returns `usize`
   */
  export function getSpectrumInPtr(): number;
  /**
   * assembly/index/getSpectrumOutPtr
   * @returns `usize`
   */
  export function getSpectrumOutPtr(): number;
  /**
   * assembly/index/resetState
   */
  export function resetState(): void;
  /**
   * assembly/index/secure_wipe
   */
  export function secure_wipe(): void;
  /**
   * assembly/index/crc32
   * @param ptr `usize`
   * @param len `i32`
   * @returns `u32`
   */
  export function crc32(ptr: number, len: number): number;
  /**
   * assembly/index/computeThroughputKbps
   * @param bytes `i32`
   * @param durationMs `f64`
   * @returns `f64`
   */
  export function computeThroughputKbps(bytes: number, durationMs: number): number;
  /**
   * assembly/index/runRemuxFromParams
   * @returns `i32`
   */
  export function runRemuxFromParams(): number;
  /**
   * assembly/index/remuxTsSegment
   * @param byteLength `i32`
   * @returns `i32`
   */
  export function remuxTsSegment(byteLength: number): number;
  /**
   * assembly/index/remuxAacSegment
   * @param byteLength `i32`
   * @returns `i32`
   */
  export function remuxAacSegment(byteLength: number): number;
  /**
   * assembly/index/computeSpectrumBars
   * @param fftBinCount `i32`
   * @param outBarCount `i32`
   */
  export function computeSpectrumBars(fftBinCount: number, outBarCount: number): void;
  /**
   * assembly/index/getInitSegmentPtr
   * @returns `usize`
   */
  export function getInitSegmentPtr(): number;
  /**
   * assembly/index/getInitSegmentLen
   * @returns `i32`
   */
  export function getInitSegmentLen(): number;
  /**
   * assembly/index/getMediaSegmentPtr
   * @returns `usize`
   */
  export function getMediaSegmentPtr(): number;
  /**
   * assembly/index/getMediaSegmentLen
   * @returns `i32`
   */
  export function getMediaSegmentLen(): number;
}
/** Instantiates the compiled WebAssembly module with the given imports. */
export declare function instantiate(module: WebAssembly.Module, imports: {
}): Promise<typeof __AdaptedExports>;
