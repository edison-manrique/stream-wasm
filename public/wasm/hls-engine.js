export async function instantiate(module, imports = {}) {
  const { exports } = await WebAssembly.instantiate(module, imports);
  const memory = exports.memory || imports.env.memory;
  const adaptedExports = Object.setPrototypeOf({
    getParamInPtr() {
      // assembly/index/getParamInPtr() => usize
      return exports.getParamInPtr() >>> 0;
    },
    getParamOutPtr() {
      // assembly/index/getParamOutPtr() => usize
      return exports.getParamOutPtr() >>> 0;
    },
    getInputPtr() {
      // assembly/index/getInputPtr() => usize
      return exports.getInputPtr() >>> 0;
    },
    getSpectrumInPtr() {
      // assembly/index/getSpectrumInPtr() => usize
      return exports.getSpectrumInPtr() >>> 0;
    },
    getSpectrumOutPtr() {
      // assembly/index/getSpectrumOutPtr() => usize
      return exports.getSpectrumOutPtr() >>> 0;
    },
    crc32(ptr, len) {
      // assembly/index/crc32(usize, i32) => u32
      return exports.crc32(ptr, len) >>> 0;
    },
    getInitSegmentPtr() {
      // assembly/index/getInitSegmentPtr() => usize
      return exports.getInitSegmentPtr() >>> 0;
    },
    getMediaSegmentPtr() {
      // assembly/index/getMediaSegmentPtr() => usize
      return exports.getMediaSegmentPtr() >>> 0;
    },
  }, exports);
  return adaptedExports;
}
