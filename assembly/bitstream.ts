import { Arena, CRC32_TABLE_PTR } from './arena';

function ensureCrcTable(): void {
  // Recomputa automáticamente si Arena.wipe() limpió la memoria
  if (load<u32>(CRC32_TABLE_PTR + 4) != 0) return;
  for (let n: u32 = 0; n < 256; n++) {
    let c: u32 = n;
    for (let k = 0; k < 8; k++) {
      const mask = <u32>(-(<i32>(c & 1)));
      c = (c >> 1) ^ (0xEDB88320 & mask);
    }
    store<u32>(CRC32_TABLE_PTR + (<usize>n << 2), c);
  }
}

// IEEE / MPEG-2 CRC32 zero-alloc por tabla estática sobre puntero en memoria WASM
export function crc32Ptr(ptr: usize, len: i32): u32 {
  if (len <= 0) return 0;
  ensureCrcTable();
  let crc: u32 = 0xFFFFFFFF;
  for (let i = 0; i < len; i++) {
    const idx = (crc ^ <u32>load<u8>(ptr + <usize>i)) & 0xFF;
    crc = (crc >> 8) ^ load<u32>(CRC32_TABLE_PTR + (<usize>idx << 2));
  }
  return ~crc;
}

// Estado del BitReader sin asignaciones en heap
let brPtr: usize = 0;
let brLen: i32 = 0;
let brByteOff: i32 = 0;
let brBitOff: i32 = 0;

// @ts-ignore
@inline
function brInit(ptr: usize, len: i32): void {
  brPtr = ptr;
  brLen = len;
  brByteOff = 0;
  brBitOff = 0;
}

function brReadBits(n: i32): u32 {
  let val: u32 = 0;
  for (let i = 0; i < n; i++) {
    val <<= 1;
    if (brByteOff < brLen) {
      const b = <i32>load<u8>(brPtr + <usize>brByteOff);
      val |= <u32>((b >> (7 - brBitOff)) & 1);
    }
    brBitOff++;
    if (brBitOff == 8) {
      brBitOff = 0;
      brByteOff++;
    }
  }
  return val;
}

function brReadUE(): u32 {
  let zeros = 0;
  while (brByteOff < brLen && brReadBits(1) == 0 && zeros < 31) {
    zeros++;
  }
  if (zeros == 0) return 0;
  return ((<u32>1) << zeros) - 1 + brReadBits(zeros);
}

function brReadSE(): i32 {
  const ue = brReadUE();
  const sign: i32 = (ue & 1) != 0 ? 1 : -1;
  return sign * <i32>((ue + 1) >> 1);
}

export class SpsMetadata {
  static profile: u8 = 0x42;
  static compat: u8 = 0xE0;
  static level: u8 = 0x1E;
  static width: i32 = 1280;
  static height: i32 = 720;

  static reset(): void {
    SpsMetadata.profile = 0x42;
    SpsMetadata.compat = 0xE0;
    SpsMetadata.level = 0x1E;
    SpsMetadata.width = 1280;
    SpsMetadata.height = 720;
  }
}

// Decodifica dimensiones y perfil H.264 usando SCRATCH_WORK via Arena.save/restore
export function parseSpsZeroAlloc(spsPtr: usize, spsLen: i32): void {
  if (spsLen < 4) return;
  SpsMetadata.profile = load<u8>(spsPtr + 1);
  SpsMetadata.compat = load<u8>(spsPtr + 2);
  SpsMetadata.level = load<u8>(spsPtr + 3);

  const saved = Arena.save();
  const cappedLen = min(spsLen, 256);
  const rbspPtr = Arena.alloc(<usize>cappedLen);
  let rbspLen = 0;

  let i = 1;
  while (i < cappedLen) {
    if (
      i + 2 < cappedLen &&
      load<u8>(spsPtr + <usize>i) == 0 &&
      load<u8>(spsPtr + <usize>(i + 1)) == 0 &&
      load<u8>(spsPtr + <usize>(i + 2)) == 3
    ) {
      store<u8>(rbspPtr + <usize>rbspLen, 0);
      store<u8>(rbspPtr + <usize>(rbspLen + 1), 0);
      rbspLen += 2;
      i += 3;
    } else {
      store<u8>(rbspPtr + <usize>rbspLen, load<u8>(spsPtr + <usize>i));
      rbspLen++;
      i++;
    }
  }

  if (rbspLen < 4) {
    Arena.restore(saved);
    return;
  }

  brInit(rbspPtr, rbspLen);
  const profileIdc = brReadBits(8);
  brReadBits(8);
  brReadBits(8);
  brReadUE();

  if (
    profileIdc == 100 || profileIdc == 110 || profileIdc == 122 ||
    profileIdc == 244 || profileIdc == 44 || profileIdc == 83 ||
    profileIdc == 86 || profileIdc == 118 || profileIdc == 128 ||
    profileIdc == 138 || profileIdc == 139 || profileIdc == 134
  ) {
    const chromaFormatIdc = brReadUE();
    if (chromaFormatIdc == 3) brReadBits(1);
    brReadUE();
    brReadUE();
    brReadBits(1);
    const seqScalingPresent = brReadBits(1);
    if (seqScalingPresent != 0) {
      const limit = chromaFormatIdc != 3 ? 8 : 12;
      for (let idx = 0; idx < limit; idx++) {
        if (brReadBits(1) != 0) {
          const sizeOfList = idx < 6 ? 16 : 64;
          let lastScale = 8;
          let nextScale = 8;
          for (let j = 0; j < sizeOfList; j++) {
            if (nextScale != 0) {
              const delta = brReadSE();
              nextScale = (lastScale + delta + 256) % 256;
            }
            lastScale = nextScale == 0 ? lastScale : nextScale;
          }
        }
      }
    }
  }

  brReadUE();
  const picOrderCntType = brReadUE();
  if (picOrderCntType == 0) {
    brReadUE();
  } else if (picOrderCntType == 1) {
    brReadBits(1);
    brReadSE();
    brReadSE();
    const numRef = <i32>brReadUE();
    for (let r = 0; r < numRef; r++) brReadSE();
  }

  brReadUE();
  brReadBits(1);
  const picWidthInMbsMinus1 = <i32>brReadUE();
  const picHeightInMapUnitsMinus1 = <i32>brReadUE();
  const frameMbsOnlyFlag = <i32>brReadBits(1);
  if (frameMbsOnlyFlag == 0) brReadBits(1);
  brReadBits(1);

  let cropLeft: i32 = 0;
  let cropRight: i32 = 0;
  let cropTop: i32 = 0;
  let cropBottom: i32 = 0;
  if (brReadBits(1) != 0) {
    cropLeft = <i32>brReadUE();
    cropRight = <i32>brReadUE();
    cropTop = <i32>brReadUE();
    cropBottom = <i32>brReadUE();
  }

  const w = (picWidthInMbsMinus1 + 1) * 16 - (cropLeft + cropRight) * 2;
  const h = (2 - frameMbsOnlyFlag) * (picHeightInMapUnitsMinus1 + 1) * 16 - (cropTop + cropBottom) * 2;
  if (w > 0 && w <= 7680 && h > 0 && h <= 4320) {
    SpsMetadata.width = w;
    SpsMetadata.height = h;
  }

  Arena.restore(saved);
}
