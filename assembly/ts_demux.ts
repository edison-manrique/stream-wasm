import {
  ADTS_CARRY_PTR,
  ADTS_CARRY_SIZE,
  AUDIO_MDAT_CAP,
  AUDIO_MDAT_PTR,
  AUDIO_PES_PTR,
  AUDIO_PES_SIZE,
  AU_NAL_LEN_PTR,
  AU_NAL_OFF_PTR,
  A_DUR_PTR,
  A_OFF_PTR,
  A_PTS_PTR,
  A_SIZE_PTR,
  Arena,
  ERR_AUDIO_MDAT_OVERFLOW,
  ERR_AUDIO_SAMPLES_OVERFLOW,
  ERR_TS_PACKET_LOSS,
  ERR_VIDEO_MDAT_OVERFLOW,
  ERR_VIDEO_PES_OVERFLOW,
  ERR_VIDEO_SAMPLES_OVERFLOW,
  MAX_AUDIO_SAMPLES,
  MAX_AU_NALUS,
  MAX_SPS_PPS_BYTES,
  MAX_VIDEO_SAMPLES,
  MEDIA_OUT_PTR,
  MOOF_RESERVE,
  PPS_BUF_PTR,
  SCRATCH_WORK_PTR,
  SPS_BUF_PTR,
  TS_INPUT_PTR,
  VIDEO_HDR_BUF_PTR,
  VIDEO_HDR_BUF_SIZE,
  VIDEO_MDAT_CAP,
  VIDEO_PES_PTR,
  VIDEO_PES_SIZE,
  V_DTS_PTR,
  V_KEY_PTR,
  V_OFF_PTR,
  V_PTS_PTR,
  V_SIZE_PTR,
  WORK_SIZE,
  wU32,
} from './arena';
import { SpsMetadata, parseSpsZeroAlloc } from './bitstream';

const TS_PACKET_SIZE: i32 = 188;
const TS_SYNC_BYTE: u8 = 0x47;
const STREAM_TYPE_H264: u8 = 0x1B;
const STREAM_TYPE_AAC: u8 = 0x0F;

const TS_WRAP_MOD: u64 = 0x200000000;
const TS_WRAP_HALF: u64 = 0x100000000;
const SWAR_ZERO_LO: u64 = 0x0101010101010101;
const SWAR_ZERO_HI: u64 = 0x8080808080808080;

const PSI_BUF_OFFSET: usize = 2048;
const PSI_BUF_CAP: i32 = 4096;
const PSI_BUF_PTR: usize = SCRATCH_WORK_PTR + PSI_BUF_OFFSET;

// "com.apple.streaming.transportStreamTimestamp\0" (45 bytes exactos)
const HLS_OWNER_LEN: i32 = 45;
const HLS_OWNER_PTR: usize = memory.data<u8>([
  0x63, 0x6F, 0x6D, 0x2E, 0x61, 0x70, 0x70, 0x6C, 0x65, 0x2E, 0x73, 0x74, 0x72, 0x65, 0x61, 0x6D,
  0x69, 0x6E, 0x67, 0x2E, 0x74, 0x72, 0x61, 0x6E, 0x73, 0x70, 0x6F, 0x72, 0x74, 0x53, 0x74, 0x72,
  0x65, 0x61, 0x6D, 0x54, 0x69, 0x6D, 0x65, 0x73, 0x74, 0x61, 0x6D, 0x70, 0x00,
]);

@inline
function getSampleRateByIdx(idx: i32): i32 {
  if (idx == 0) return 96000;
  if (idx == 1) return 88200;
  if (idx == 2) return 64000;
  if (idx == 3) return 48000;
  if (idx == 4) return 44100;
  if (idx == 5) return 32000;
  if (idx == 6) return 24000;
  if (idx == 7) return 22050;
  if (idx == 8) return 16000;
  if (idx == 9) return 12000;
  if (idx == 10) return 11025;
  if (idx == 11) return 8000;
  if (idx == 12) return 7350;
  return 48000;
}

export class DemuxState {
  static pmtPid: i32 = -1;
  static videoPid: i32 = -1;
  static audioPid: i32 = -1;
  static patVersion: i32 = -1;
  static pmtVersion: i32 = -1;

  static videoPesLen: i32 = 0;
  static audioPesLen: i32 = 0;

  static spsLen: i32 = 0;
  static ppsLen: i32 = 0;

  static audioProfile: i32 = 2;
  static audioFreqIdx: i32 = 3;
  static audioChannels: i32 = 2;
  static audioSampleRate: i32 = 48000;
  static hasAudioConfig: bool = false;
  static initDirty: bool = true;

  static processedPackets: i32 = 0;
  static keyframeCount: i32 = 0;
  static errorFlags: i32 = 0;
  static lastPts90k: u64 = 0;
  static lastVideoPts90k: u64 = 0;
  static lastVideoDts90k: u64 = 0;
  static hasVideoDts: bool = false;
  static lastVideoDur: u32 = 3000;
  static expectedAudioPts90k: u64 = 0;
  static hasAudioClock: bool = false;
  static expectedAudioSamples: u64 = 0;
  static firstAudioTimeSamples: u64 = 0;

  static hasPtsEpoch: bool = false;
  static lastRawPts90k: u64 = 0;
  static ptsWrapEpoch: u64 = 0;

  static lastVideoCc: i32 = -1;
  static lastAudioCc: i32 = -1;
  static psiLen: i32 = 0;
  static psiTarget: i32 = 0;
  static psiPid: i32 = -1;

  static adtsCarryLen: i32 = 0;

  static videoSampleCount: i32 = 0;
  static audioSampleCount: i32 = 0;
  static videoMdatLen: i32 = 0;
  static audioMdatLen: i32 = 0;

  static curAuActive: bool = false;
  static curAuHasAnyNal: bool = false;
  static curAuHasVcl: bool = false;
  static curAuHasPts: bool = false;
  static curAuHasDts: bool = false;
  static curAuPts90k: u64 = 0;
  static curAuDts90k: u64 = 0;
  static pendingPesHasPts: bool = false;
  static pendingPesHasDts: bool = false;
  static pendingPesPts90k: u64 = 0;
  static pendingPesDts90k: u64 = 0;
  static pendingPesUsed: bool = false;
  static sawAudInSegment: bool = false;
  static auScanPos: i32 = 0;
  static auNalCount: i32 = 0;
  static curAuNalStart: i32 = -1;
  static auNalOverflowed: bool = false;
  static auLastRecordedEnd: i32 = 0;
  static collectingVideoHdr: bool = false;
  static videoHdrLen: i32 = 0;
  static videoHdrTarget: i32 = 9;

  static reset(): void {
    DemuxState.pmtPid = -1;
    DemuxState.videoPid = -1;
    DemuxState.audioPid = -1;
    DemuxState.patVersion = -1;
    DemuxState.pmtVersion = -1;
    DemuxState.videoPesLen = 0;
    DemuxState.audioPesLen = 0;
    DemuxState.spsLen = 0;
    DemuxState.ppsLen = 0;
    DemuxState.audioProfile = 2;
    DemuxState.audioFreqIdx = 3;
    DemuxState.audioChannels = 2;
    DemuxState.audioSampleRate = 48000;
    DemuxState.hasAudioConfig = false;
    DemuxState.initDirty = true;
    DemuxState.processedPackets = 0;
    DemuxState.keyframeCount = 0;
    DemuxState.errorFlags = 0;
    DemuxState.lastPts90k = 0;
    DemuxState.lastVideoPts90k = 0;
    DemuxState.lastVideoDts90k = 0;
    DemuxState.hasVideoDts = false;
    DemuxState.lastVideoDur = 3000;
    DemuxState.expectedAudioPts90k = 0;
    DemuxState.hasAudioClock = false;
    DemuxState.expectedAudioSamples = 0;
    DemuxState.firstAudioTimeSamples = 0;
    DemuxState.hasPtsEpoch = false;
    DemuxState.lastRawPts90k = 0;
    DemuxState.ptsWrapEpoch = 0;
    DemuxState.lastVideoCc = -1;
    DemuxState.lastAudioCc = -1;
    DemuxState.psiLen = 0;
    DemuxState.psiTarget = 0;
    DemuxState.psiPid = -1;
    DemuxState.adtsCarryLen = 0;
    DemuxState.videoSampleCount = 0;
    DemuxState.audioSampleCount = 0;
    DemuxState.videoMdatLen = 0;
    DemuxState.audioMdatLen = 0;
    DemuxState.curAuActive = false;
    DemuxState.curAuHasAnyNal = false;
    DemuxState.curAuHasVcl = false;
    DemuxState.curAuHasPts = false;
    DemuxState.curAuHasDts = false;
    DemuxState.curAuPts90k = 0;
    DemuxState.curAuDts90k = 0;
    DemuxState.pendingPesHasPts = false;
    DemuxState.pendingPesHasDts = false;
    DemuxState.pendingPesPts90k = 0;
    DemuxState.pendingPesDts90k = 0;
    DemuxState.pendingPesUsed = false;
    DemuxState.sawAudInSegment = false;
    DemuxState.auScanPos = 0;
    DemuxState.auNalCount = 0;
    DemuxState.curAuNalStart = -1;
    DemuxState.auNalOverflowed = false;
    DemuxState.auLastRecordedEnd = 0;
    DemuxState.collectingVideoHdr = false;
    DemuxState.videoHdrLen = 0;
    DemuxState.videoHdrTarget = 9;
    SpsMetadata.reset();
  }

  static beginSegment(): void {
    DemuxState.videoPesLen = 0;
    DemuxState.audioPesLen = 0;
    DemuxState.videoSampleCount = 0;
    DemuxState.audioSampleCount = 0;
    DemuxState.videoMdatLen = 0;
    DemuxState.audioMdatLen = 0;
    DemuxState.firstAudioTimeSamples = DemuxState.expectedAudioSamples;
    DemuxState.lastVideoCc = -1;
    DemuxState.lastAudioCc = -1;
    DemuxState.psiLen = 0;
    DemuxState.psiTarget = 0;
    DemuxState.psiPid = -1;
    DemuxState.curAuActive = false;
    DemuxState.curAuHasAnyNal = false;
    DemuxState.curAuHasVcl = false;
    DemuxState.curAuHasPts = false;
    DemuxState.curAuHasDts = false;
    DemuxState.curAuPts90k = 0;
    DemuxState.curAuDts90k = 0;
    DemuxState.pendingPesHasPts = false;
    DemuxState.pendingPesHasDts = false;
    DemuxState.pendingPesPts90k = 0;
    DemuxState.pendingPesDts90k = 0;
    DemuxState.pendingPesUsed = false;
    DemuxState.sawAudInSegment = false;
    DemuxState.auScanPos = 0;
    DemuxState.auNalCount = 0;
    DemuxState.curAuNalStart = -1;
    DemuxState.auNalOverflowed = false;
    DemuxState.auLastRecordedEnd = 0;
    DemuxState.collectingVideoHdr = false;
    DemuxState.videoHdrLen = 0;
    DemuxState.videoHdrTarget = 9;
  }
}

@inline
function parseTimestamp90k(base: usize, off: i32): u64 {
  const b0 = <u64>(load<u8>(base + <usize>off) & 0x0E);
  const b1 = <u64>load<u8>(base + <usize>(off + 1));
  const b2 = <u64>(load<u8>(base + <usize>(off + 2)) & 0xFE);
  const b3 = <u64>load<u8>(base + <usize>(off + 3));
  const b4 = <u64>(load<u8>(base + <usize>(off + 4)) & 0xFE);
  return (b0 << 29) | (b1 << 22) | (b2 << 14) | (b3 << 7) | (b4 >> 1);
}

// Extiende timestamps de 33 bits a 64 bits manejando wraparound (~26.5h) y reordenamiento B-frame
function unwrapPts90k(raw33: u64): u64 {
  const masked = raw33 & <u64>0x1FFFFFFFF;
  if (!DemuxState.hasPtsEpoch) {
    DemuxState.hasPtsEpoch = true;
    DemuxState.ptsWrapEpoch = 0;
    DemuxState.lastRawPts90k = masked;
    return masked;
  }

  const diff: i64 = <i64>masked - <i64>DemuxState.lastRawPts90k;
  if (diff < -(<i64>TS_WRAP_HALF)) {
    DemuxState.ptsWrapEpoch += TS_WRAP_MOD;
    DemuxState.lastRawPts90k = masked;
    return DemuxState.ptsWrapEpoch + masked;
  }
  if (diff > <i64>TS_WRAP_HALF && DemuxState.ptsWrapEpoch >= TS_WRAP_MOD) {
    return (DemuxState.ptsWrapEpoch - TS_WRAP_MOD) + masked;
  }
  if (diff >= 0 || diff < -900000) {
    DemuxState.lastRawPts90k = masked;
  }
  return DemuxState.ptsWrapEpoch + masked;
}

// CRC-32/MPEG-2 (ISO/IEC 13818-1, polinomio MSB-first 0x04C11DB7, sin reflexión ni XOR final)
function mpeg2Crc32(ptr: usize, len: i32): u32 {
  let crc: u32 = 0xFFFFFFFF;
  for (let i = 0; i < len; i++) {
    crc ^= (<u32>load<u8>(ptr + <usize>i)) << 24;
    for (let b = 0; b < 8; b++) {
      if ((crc & 0x80000000) != 0) {
        crc = (crc << 1) ^ 0x04C11DB7;
      } else {
        crc <<= 1;
      }
    }
  }
  return crc;
}

function memBytesEqual(ptrA: usize, lenA: i32, ptrB: usize, lenB: i32): bool {
  if (lenA != lenB) return false;
  let i = 0;
  while (i + 8 <= lenA) {
    if (load<u64>(ptrA + <usize>i) != load<u64>(ptrB + <usize>i)) return false;
    i += 8;
  }
  while (i < lenA) {
    if (load<u8>(ptrA + <usize>i) != load<u8>(ptrB + <usize>i)) return false;
    i++;
  }
  return true;
}

function trimTrailingZeroBytes(ptr: usize, len: i32): i32 {
  let outLen = len;
  while (outLen > 1 && load<u8>(ptr + <usize>(outLen - 1)) == 0) {
    outLen--;
  }
  return outLen;
}

function handleNalUnit(nalPtr: usize, naluLen: i32, sampleState: i32): i32 {
  if (naluLen <= 0) return sampleState;
  const nalType = load<u8>(nalPtr) & 0x1F;
  if (nalType == 7) {
    const cleanLen = trimTrailingZeroBytes(nalPtr, naluLen);
    const copyLen = min(cleanLen, <i32>MAX_SPS_PPS_BYTES);
    if (!memBytesEqual(SPS_BUF_PTR, DemuxState.spsLen, nalPtr, copyLen)) {
      memory.copy(SPS_BUF_PTR, nalPtr, <usize>copyLen);
      DemuxState.spsLen = copyLen;
      parseSpsZeroAlloc(SPS_BUF_PTR, copyLen);
      DemuxState.initDirty = true;
    }
    return sampleState;
  }
  if (nalType == 8) {
    const cleanLen = trimTrailingZeroBytes(nalPtr, naluLen);
    const copyLen = min(cleanLen, <i32>MAX_SPS_PPS_BYTES);
    if (!memBytesEqual(PPS_BUF_PTR, DemuxState.ppsLen, nalPtr, copyLen)) {
      memory.copy(PPS_BUF_PTR, nalPtr, <usize>copyLen);
      DemuxState.ppsLen = copyLen;
      DemuxState.initDirty = true;
    }
    return sampleState;
  }
  if (nalType == 9) return sampleState; // skip AUD

  if (DemuxState.videoMdatLen + 4 + naluLen > <i32>VIDEO_MDAT_CAP) {
    DemuxState.errorFlags |= ERR_VIDEO_MDAT_OVERFLOW;
    return sampleState;
  }

  let nextState = sampleState;
  if (nalType == 5) {
    nextState |= 1; // isKeyframe bit
  }

  // Escritura zero-copy directa a MEDIA_OUT_PTR + MOOF_RESERVE (sin VIDEO_MDAT_PTR intermedio)
  const dstBase = MEDIA_OUT_PTR + MOOF_RESERVE;
  DemuxState.videoMdatLen = wU32(dstBase, DemuxState.videoMdatLen, <u32>naluLen);
  memory.copy(dstBase + <usize>DemuxState.videoMdatLen, nalPtr, <usize>naluLen);
  DemuxState.videoMdatLen += naluLen;
  return nextState;
}

@inline
function recordClosedAuNal(start: i32, end: i32): void {
  if (start < 0 || end <= start || DemuxState.auNalOverflowed) return;
  const count = DemuxState.auNalCount;
  if (count < MAX_AU_NALUS) {
    store<i32>(AU_NAL_OFF_PTR + (<usize>count << 2), start);
    store<i32>(AU_NAL_LEN_PTR + (<usize>count << 2), end - start);
    DemuxState.auNalCount = count + 1;
    DemuxState.auLastRecordedEnd = end;
  } else {
    DemuxState.auNalOverflowed = true;
  }
}

@inline
function resetAuScanMeta(): void {
  DemuxState.auNalCount = 0;
  DemuxState.curAuNalStart = -1;
  DemuxState.auNalOverflowed = false;
  DemuxState.auLastRecordedEnd = 0;
}

function flushVideoPes(len: i32): void {
  if (len <= 0) {
    DemuxState.curAuActive = false;
    DemuxState.curAuHasAnyNal = false;
    DemuxState.curAuHasVcl = false;
    DemuxState.curAuHasPts = false;
    DemuxState.curAuHasDts = false;
    resetAuScanMeta();
    return;
  }
  if (DemuxState.videoSampleCount >= MAX_VIDEO_SAMPLES) {
    DemuxState.errorFlags |= ERR_VIDEO_SAMPLES_OVERFLOW;
    DemuxState.curAuActive = false;
    DemuxState.curAuHasAnyNal = false;
    DemuxState.curAuHasVcl = false;
    DemuxState.curAuHasPts = false;
    DemuxState.curAuHasDts = false;
    resetAuScanMeta();
    return;
  }

  let dts: u64 = DemuxState.hasVideoDts
    ? DemuxState.lastVideoDts90k + <u64>DemuxState.lastVideoDur
    : DemuxState.lastVideoPts90k;
  let pts: u64 = dts;
  if (DemuxState.curAuHasPts) {
    pts = DemuxState.curAuPts90k;
    dts = DemuxState.curAuHasDts ? DemuxState.curAuDts90k : pts;
  }
  if (DemuxState.hasVideoDts && dts < DemuxState.lastVideoDts90k) {
    // Evita retroceso leve de DTS sin acumular deriva (trun v1 compensa con CTS firmado)
    if (DemuxState.lastVideoDts90k - dts < 900000) {
      dts = DemuxState.lastVideoDts90k;
    }
  }

  const sampleStartOffset = DemuxState.videoMdatLen;
  let sampleState = 0;

  // 1) Despacho directo sin reescaneo de todos los NALUs ya localizados en scanAndSplitVideoAu()
  const closedCount = DemuxState.auNalCount;
  for (let n = 0; n < closedCount; n++) {
    const nOff = load<i32>(AU_NAL_OFF_PTR + (<usize>n << 2));
    const nLen = load<i32>(AU_NAL_LEN_PTR + (<usize>n << 2));
    sampleState = handleNalUnit(VIDEO_PES_PTR + <usize>nOff, nLen, sampleState);
  }

  if (DemuxState.auNalOverflowed) {
    // Fallback SIMD+SWAR solo si un frame excede MAX_AU_NALUS (1024 NALUs en un AU)
    const zeroVec = i8x16.splat(0);
    let i = DemuxState.auLastRecordedEnd;
    let nalStart = -1;
    while (i + 2 < len) {
      if (i + 32 <= len) {
        const c0 = v128.load(VIDEO_PES_PTR + <usize>i);
        const c1 = v128.load(VIDEO_PES_PTR + <usize>(i + 16));
        const minBytes = i8x16.min_u(c0, c1);
        if (i8x16.bitmask(i8x16.eq(minBytes, zeroVec)) == 0) {
          i += 32;
          continue;
        }
        const m0 = i8x16.bitmask(i8x16.eq(c0, zeroVec));
        if (m0 != 0) {
          i += <i32>ctz<i32>(m0);
        } else {
          const m1 = i8x16.bitmask(i8x16.eq(c1, zeroVec));
          i += 16 + <i32>ctz<i32>(m1);
        }
        if (i + 2 >= len) break;
      } else if (i + 8 <= len) {
        const word = load<u64>(VIDEO_PES_PTR + <usize>i);
        const zeroMask = (word - SWAR_ZERO_LO) & ~word & SWAR_ZERO_HI;
        if (zeroMask == 0) {
          i += 8;
          continue;
        }
        const firstZeroIdx = <i32>(ctz<u64>(zeroMask) >> 3);
        i += firstZeroIdx;
        if (i + 2 >= len) break;
      } else if (load<u8>(VIDEO_PES_PTR + <usize>i) != 0) {
        i++;
        continue;
      }

      if (load<u8>(VIDEO_PES_PTR + <usize>(i + 1)) != 0) {
        i += 2;
        continue;
      }

      const b2 = load<u8>(VIDEO_PES_PTR + <usize>(i + 2));
      let scLen = 0;
      if (b2 == 1) {
        scLen = 3;
      } else if (b2 == 0) {
        if (i + 3 < len && load<u8>(VIDEO_PES_PTR + <usize>(i + 3)) == 1) {
          scLen = 4;
        }
      } else {
        i += 3;
        continue;
      }

      if (scLen > 0) {
        if (nalStart >= 0 && i > nalStart) {
          sampleState = handleNalUnit(VIDEO_PES_PTR + <usize>nalStart, i - nalStart, sampleState);
        }
        i += scLen;
        nalStart = i;
      } else {
        i++;
      }
    }

    if (nalStart >= 0 && len > nalStart) {
      sampleState = handleNalUnit(VIDEO_PES_PTR + <usize>nalStart, len - nalStart, sampleState);
    }
  } else if (DemuxState.curAuNalStart >= 0 && DemuxState.curAuNalStart < len) {
    // 2) Último NALU abierto al final del segmento: solo revisamos la cola [auScanPos..len) (~0-4 bytes)
    let nalStart = DemuxState.curAuNalStart;
    let i = max(nalStart, DemuxState.auScanPos);
    while (i + 2 < len) {
      if (
        load<u8>(VIDEO_PES_PTR + <usize>i) == 0 &&
        load<u8>(VIDEO_PES_PTR + <usize>(i + 1)) == 0
      ) {
        const b2 = load<u8>(VIDEO_PES_PTR + <usize>(i + 2));
        let scLen = 0;
        if (b2 == 1) {
          scLen = 3;
        } else if (b2 == 0 && i + 3 < len && load<u8>(VIDEO_PES_PTR + <usize>(i + 3)) == 1) {
          scLen = 4;
        }
        if (scLen > 0) {
          if (i > nalStart) {
            sampleState = handleNalUnit(VIDEO_PES_PTR + <usize>nalStart, i - nalStart, sampleState);
          }
          i += scLen;
          nalStart = i;
          continue;
        }
      }
      i++;
    }
    if (len > nalStart) {
      sampleState = handleNalUnit(VIDEO_PES_PTR + <usize>nalStart, len - nalStart, sampleState);
    }
  }

  // No emitir frames de video antes de conocer SPS + PPS válidos
  if (DemuxState.spsLen == 0 || DemuxState.ppsLen == 0) {
    DemuxState.videoMdatLen = sampleStartOffset;
    DemuxState.curAuActive = false;
    DemuxState.curAuHasAnyNal = false;
    DemuxState.curAuHasVcl = false;
    DemuxState.curAuHasPts = false;
    DemuxState.curAuHasDts = false;
    resetAuScanMeta();
    return;
  }

  const sampleSize = DemuxState.videoMdatLen - sampleStartOffset;
  if (sampleSize > 0) {
    if (DemuxState.curAuHasPts) {
      DemuxState.lastVideoPts90k = pts;
      if (pts > DemuxState.lastPts90k || (DemuxState.lastPts90k - pts) > 900000) {
        DemuxState.lastPts90k = pts;
      }
    }
    DemuxState.lastVideoDts90k = dts;
    DemuxState.hasVideoDts = true;

    const idx = DemuxState.videoSampleCount;
    const isKey: u8 = (sampleState & 1) != 0 ? 1 : 0;
    store<u64>(V_PTS_PTR + (<usize>idx << 3), pts);
    store<u64>(V_DTS_PTR + (<usize>idx << 3), dts);
    store<i32>(V_OFF_PTR + (<usize>idx << 2), sampleStartOffset);
    store<i32>(V_SIZE_PTR + (<usize>idx << 2), sampleSize);
    store<u8>(V_KEY_PTR + <usize>idx, isKey);
    if (isKey != 0) DemuxState.keyframeCount++;
    DemuxState.videoSampleCount = idx + 1;
  }

  DemuxState.curAuActive = false;
  DemuxState.curAuHasAnyNal = false;
  DemuxState.curAuHasVcl = false;
  DemuxState.curAuHasPts = false;
  DemuxState.curAuHasDts = false;
  resetAuScanMeta();
}

// Detecta límites reales de Access Unit en flujo Annex-B y registra NALUs en un solo pase SIMD (32B/ciclo)
function scanAndSplitVideoAu(): void {
  let len = DemuxState.videoPesLen;
  let i = DemuxState.auScanPos;
  let nextScanPos = -1;
  const zeroVec = i8x16.splat(0);

  while (i + 3 < len) {
    if (i + 32 <= len) {
      const c0 = v128.load(VIDEO_PES_PTR + <usize>i);
      const c1 = v128.load(VIDEO_PES_PTR + <usize>(i + 16));
      const minBytes = i8x16.min_u(c0, c1);
      if (i8x16.bitmask(i8x16.eq(minBytes, zeroVec)) == 0) {
        i += 32;
        continue;
      }
      const m0 = i8x16.bitmask(i8x16.eq(c0, zeroVec));
      if (m0 != 0) {
        i += <i32>ctz<i32>(m0);
      } else {
        const m1 = i8x16.bitmask(i8x16.eq(c1, zeroVec));
        i += 16 + <i32>ctz<i32>(m1);
      }
      if (i + 3 >= len) break;
    } else if (i + 8 <= len) {
      const word = load<u64>(VIDEO_PES_PTR + <usize>i);
      const zeroMask = (word - SWAR_ZERO_LO) & ~word & SWAR_ZERO_HI;
      if (zeroMask == 0) {
        i += 8;
        continue;
      }
      const firstZeroIdx = <i32>(ctz<u64>(zeroMask) >> 3);
      i += firstZeroIdx;
      if (i + 3 >= len) break;
    } else if (load<u8>(VIDEO_PES_PTR + <usize>i) != 0) {
      i++;
      continue;
    }

    if (load<u8>(VIDEO_PES_PTR + <usize>(i + 1)) != 0) {
      i += 2;
      continue;
    }

    const b2 = load<u8>(VIDEO_PES_PTR + <usize>(i + 2));
    let scStart = i;
    let nalHdrPos = -1;

    if (b2 == 1) {
      if (i > 0 && load<u8>(VIDEO_PES_PTR + <usize>(i - 1)) == 0) {
        scStart = i - 1;
      }
      nalHdrPos = i + 3;
    } else if (b2 == 0) {
      if (i + 3 >= len) {
        nextScanPos = i;
        break;
      }
      if (load<u8>(VIDEO_PES_PTR + <usize>(i + 3)) == 1) {
        nalHdrPos = i + 4;
      } else {
        i++;
        continue;
      }
    } else {
      i += 3;
      continue;
    }

    if (nalHdrPos >= len) {
      nextScanPos = scStart;
      break;
    }

    const nalType = <i32>(load<u8>(VIDEO_PES_PTR + <usize>nalHdrPos) & 0x1F);
    if (!DemuxState.sawAudInSegment && (nalType == 1 || nalType == 5) && nalHdrPos + 1 >= len) {
      nextScanPos = scStart;
      break;
    }

    if (nalType == 9) {
      DemuxState.sawAudInSegment = true;
    }

    if (DemuxState.curAuNalStart >= 0) {
      recordClosedAuNal(DemuxState.curAuNalStart, scStart);
      DemuxState.curAuNalStart = -1;
    }

    let startsNewAu = false;
    if (DemuxState.curAuHasVcl) {
      if (nalType == 9 || nalType == 7 || nalType == 8 || nalType == 6) {
        startsNewAu = true;
      } else if (!DemuxState.sawAudInSegment && (nalType == 1 || nalType == 5)) {
        if ((load<u8>(VIDEO_PES_PTR + <usize>(nalHdrPos + 1)) & 0x80) != 0) {
          startsNewAu = true;
        }
      }
    } else if (DemuxState.curAuHasAnyNal && nalType == 9) {
      startsNewAu = true;
    }

    if (startsNewAu && scStart > 0) {
      flushVideoPes(scStart);
      const remLen = len - scStart;
      if (remLen > 0) {
        memory.copy(VIDEO_PES_PTR, VIDEO_PES_PTR + <usize>scStart, <usize>remLen);
      }
      DemuxState.videoPesLen = remLen;
      len = remLen;
      nalHdrPos -= scStart;
      scStart = 0;

      DemuxState.curAuActive = true;
      DemuxState.curAuHasAnyNal = false;
      DemuxState.curAuHasVcl = false;
      if (!DemuxState.pendingPesUsed && DemuxState.pendingPesHasPts) {
        DemuxState.curAuHasPts = true;
        DemuxState.curAuHasDts = DemuxState.pendingPesHasDts;
        DemuxState.curAuPts90k = DemuxState.pendingPesPts90k;
        DemuxState.curAuDts90k = DemuxState.pendingPesDts90k;
        DemuxState.pendingPesUsed = true;
      }
    }

    if (!DemuxState.curAuHasAnyNal) {
      DemuxState.curAuActive = true;
      if (!DemuxState.curAuHasPts && !DemuxState.pendingPesUsed && DemuxState.pendingPesHasPts) {
        DemuxState.curAuHasPts = true;
        DemuxState.curAuHasDts = DemuxState.pendingPesHasDts;
        DemuxState.curAuPts90k = DemuxState.pendingPesPts90k;
        DemuxState.curAuDts90k = DemuxState.pendingPesDts90k;
        DemuxState.pendingPesUsed = true;
      }
    }

    DemuxState.curAuHasAnyNal = true;
    if (nalType >= 1 && nalType <= 5) {
      DemuxState.curAuHasVcl = true;
    }
    DemuxState.curAuNalStart = nalHdrPos;
    i = nalHdrPos + 1;
  }

  if (nextScanPos >= 0) {
    DemuxState.auScanPos = nextScanPos;
  } else {
    DemuxState.auScanPos = max(0, len - 3);
  }
}

@inline
function appendVideoEsBytes(srcPtr: usize, len: i32): void {
  let rem = len;
  let curPtr = srcPtr;
  while (rem > 0) {
    const avail = <i32>VIDEO_PES_SIZE - DemuxState.videoPesLen;
    if (rem > avail) {
      DemuxState.errorFlags |= ERR_VIDEO_PES_OVERFLOW;
      // Descarta el AU corrupto/desbordado en lugar de contaminar mdat y reanuda en el siguiente start code
      DemuxState.videoPesLen = 0;
      DemuxState.auScanPos = 0;
      DemuxState.curAuHasAnyNal = false;
      DemuxState.curAuHasVcl = false;
      DemuxState.curAuHasPts = false;
      DemuxState.curAuHasDts = false;
      DemuxState.curAuActive = true;
      resetAuScanMeta();
      if (rem > <i32>VIDEO_PES_SIZE) {
        const skip = rem - <i32>VIDEO_PES_SIZE;
        curPtr += <usize>skip;
        rem = <i32>VIDEO_PES_SIZE;
      }
      memory.copy(VIDEO_PES_PTR, curPtr, <usize>rem);
      DemuxState.videoPesLen = rem;
      scanAndSplitVideoAu();
      break;
    }
    memory.copy(
      VIDEO_PES_PTR + <usize>DemuxState.videoPesLen,
      curPtr,
      <usize>rem,
    );
    DemuxState.videoPesLen += rem;
    scanAndSplitVideoAu();
    break;
  }
}

function commitVideoPesHeader(): void {
  DemuxState.collectingVideoHdr = false;
  const len = DemuxState.videoHdrLen;
  DemuxState.videoHdrLen = 0;
  DemuxState.videoHdrTarget = 9;

  if (len < 9) return;
  if (
    load<u8>(VIDEO_HDR_BUF_PTR) != 0 ||
    load<u8>(VIDEO_HDR_BUF_PTR + 1) != 0 ||
    load<u8>(VIDEO_HDR_BUF_PTR + 2) != 1
  ) {
    return;
  }

  const flags2 = load<u8>(VIDEO_HDR_BUF_PTR + 7);
  const hdrDataLen = <i32>load<u8>(VIDEO_HDR_BUF_PTR + 8);
  const esStart = 9 + hdrDataLen;
  if (esStart > len) return;

  const hasPts = (flags2 & 0x80) != 0 && hdrDataLen >= 5 && esStart >= 14;
  const hasDts = hasPts && (flags2 & 0x40) != 0 && hdrDataLen >= 10 && esStart >= 19;
  let pts: u64 = 0;
  let dts: u64 = 0;
  if (hasPts) {
    pts = unwrapPts90k(parseTimestamp90k(VIDEO_HDR_BUF_PTR, 9));
    dts = hasDts ? unwrapPts90k(parseTimestamp90k(VIDEO_HDR_BUF_PTR, 14)) : pts;
  }

  DemuxState.pendingPesHasPts = hasPts;
  DemuxState.pendingPesHasDts = hasDts;
  DemuxState.pendingPesPts90k = pts;
  DemuxState.pendingPesDts90k = dts;
  DemuxState.pendingPesUsed = false;
  DemuxState.curAuActive = true;

  const esAvail = len - esStart;
  if (esAvail > 0) {
    appendVideoEsBytes(VIDEO_HDR_BUF_PTR + <usize>esStart, esAvail);
  }
}

function processVideoPacket(payloadOffset: i32, payloadLen: i32, pusi: bool): void {
  if (pusi) {
    if (DemuxState.collectingVideoHdr) {
      commitVideoPesHeader();
    }
    DemuxState.collectingVideoHdr = true;
    DemuxState.videoHdrLen = 0;
    DemuxState.videoHdrTarget = 9;
  }

  let off = payloadOffset;
  let rem = payloadLen;

  if (DemuxState.collectingVideoHdr && rem > 0) {
    if (DemuxState.videoHdrLen < 9) {
      const need9 = min(rem, 9 - DemuxState.videoHdrLen);
      memory.copy(
        VIDEO_HDR_BUF_PTR + <usize>DemuxState.videoHdrLen,
        TS_INPUT_PTR + <usize>off,
        <usize>need9,
      );
      DemuxState.videoHdrLen += need9;
      off += need9;
      rem -= need9;

      if (DemuxState.videoHdrLen >= 9) {
        if (
          load<u8>(VIDEO_HDR_BUF_PTR) != 0 ||
          load<u8>(VIDEO_HDR_BUF_PTR + 1) != 0 ||
          load<u8>(VIDEO_HDR_BUF_PTR + 2) != 1
        ) {
          DemuxState.collectingVideoHdr = false;
          DemuxState.videoHdrLen = 0;
          return;
        }
        const pesPacketLen =
          ((<i32>load<u8>(VIDEO_HDR_BUF_PTR + 4)) << 8) |
          <i32>load<u8>(VIDEO_HDR_BUF_PTR + 5);
        const hdrDataLen = <i32>load<u8>(VIDEO_HDR_BUF_PTR + 8);
        let target = 9 + hdrDataLen;
        if (pesPacketLen > 0) {
          target = min(target, 6 + pesPacketLen);
        }
        DemuxState.videoHdrTarget = min(target, <i32>VIDEO_HDR_BUF_SIZE);
      }
    }

    if (DemuxState.collectingVideoHdr && rem > 0) {
      const needMore = min(rem, DemuxState.videoHdrTarget - DemuxState.videoHdrLen);
      if (needMore > 0) {
        memory.copy(
          VIDEO_HDR_BUF_PTR + <usize>DemuxState.videoHdrLen,
          TS_INPUT_PTR + <usize>off,
          <usize>needMore,
        );
        DemuxState.videoHdrLen += needMore;
        off += needMore;
        rem -= needMore;
      }
    }

    if (DemuxState.collectingVideoHdr && DemuxState.videoHdrLen >= DemuxState.videoHdrTarget) {
      commitVideoPesHeader();
    }
  }

  if (!DemuxState.collectingVideoHdr && DemuxState.curAuActive && rem > 0) {
    appendVideoEsBytes(TS_INPUT_PTR + <usize>off, rem);
  }
}

export function scanAdtsFrames(
  basePtr: usize,
  startPos: i32,
  endPos: i32,
  initialPts90k: u64,
  hasExplicitPts: bool = true,
  stopAfterPos: i32 = -1,
): i32 {
  let pos = startPos;
  let emittedHere: i32 = 0;

  while (pos + 7 <= endPos) {
    if (stopAfterPos >= 0 && pos >= stopAfterPos) break;

    if (DemuxState.audioSampleCount >= MAX_AUDIO_SAMPLES) {
      DemuxState.errorFlags |= ERR_AUDIO_SAMPLES_OVERFLOW;
      break;
    }

    if (load<u8>(basePtr + <usize>pos) == 0xFF && (load<u8>(basePtr + <usize>(pos + 1)) & 0xF6) == 0xF0) {
      const protectionAbsent = load<u8>(basePtr + <usize>(pos + 1)) & 0x01;
      const b2 = load<u8>(basePtr + <usize>(pos + 2));
      const b3 = load<u8>(basePtr + <usize>(pos + 3));
      const b4 = load<u8>(basePtr + <usize>(pos + 4));
      const b5 = load<u8>(basePtr + <usize>(pos + 5));

      const profile = <i32>((b2 >> 6) & 0x03) + 1;
      const freqIdx = <i32>((b2 >> 2) & 0x0F);
      const chanCfg = <i32>(((b2 & 0x01) << 2) | ((b3 >> 6) & 0x03));
      const frameLen = <i32>(
        ((<u32>(b3 & 0x03)) << 11) |
        ((<u32>b4) << 3) |
        ((<u32>(b5 >> 5)) & 0x07)
      );
      const adtsHdrLen = protectionAbsent == 1 ? 7 : 9;

      if (freqIdx > 12 || frameLen <= adtsHdrLen) {
        pos++;
        continue;
      }
      if (pos + frameLen > endPos) break;

      const sr = getSampleRateByIdx(freqIdx);
      const normChan = chanCfg > 0 ? chanCfg : 2;
      if (
        !DemuxState.hasAudioConfig ||
        DemuxState.audioFreqIdx != freqIdx ||
        DemuxState.audioChannels != normChan ||
        DemuxState.audioProfile != profile
      ) {
        DemuxState.audioProfile = profile;
        DemuxState.audioFreqIdx = freqIdx;
        DemuxState.audioChannels = normChan;
        DemuxState.audioSampleRate = sr;
        DemuxState.hasAudioConfig = true;
        DemuxState.initDirty = true;
        if (DemuxState.hasAudioClock && emittedHere == 0) {
          DemuxState.expectedAudioSamples = (initialPts90k * <u64>sr + 45000) / 90000;
        }
      }

      if (emittedHere == 0) {
        if (!DemuxState.hasAudioClock) {
          DemuxState.expectedAudioSamples = (initialPts90k * <u64>sr + 45000) / 90000;
          DemuxState.hasAudioClock = true;
        } else if (hasExplicitPts) {
          const ptsSamples = (initialPts90k * <u64>sr + 45000) / 90000;
          const delta =
            ptsSamples >= DemuxState.expectedAudioSamples
              ? ptsSamples - DemuxState.expectedAudioSamples
              : DemuxState.expectedAudioSamples - ptsSamples;
          // Evita error de redondeo (±1 muestra) pero sincroniza ante saltos/discontinuidades (>64 muestras)
          if (delta > 64) {
            DemuxState.expectedAudioSamples = ptsSamples;
          }
        }
        if (DemuxState.audioSampleCount == 0) {
          DemuxState.firstAudioTimeSamples = DemuxState.expectedAudioSamples;
          const firstPts90k = hasExplicitPts
            ? initialPts90k
            : (DemuxState.firstAudioTimeSamples * 90000) / <u64>sr;
          store<u64>(A_PTS_PTR, firstPts90k);
        }
      }

      const rawLen = frameLen - adtsHdrLen;
      if (DemuxState.audioMdatLen + rawLen > <i32>AUDIO_MDAT_CAP) {
        DemuxState.errorFlags |= ERR_AUDIO_MDAT_OVERFLOW;
        break;
      }

      const sampleOff = DemuxState.audioMdatLen;
      memory.copy(AUDIO_MDAT_PTR + <usize>sampleOff, basePtr + <usize>(pos + adtsHdrLen), <usize>rawLen);
      DemuxState.audioMdatLen += rawLen;

      const idx = DemuxState.audioSampleCount;
      store<i32>(A_OFF_PTR + (<usize>idx << 2), sampleOff);
      store<i32>(A_SIZE_PTR + (<usize>idx << 2), rawLen);
      store<u32>(A_DUR_PTR + (<usize>idx << 2), 1024);
      DemuxState.audioSampleCount = idx + 1;

      DemuxState.expectedAudioSamples += 1024;
      emittedHere++;
      pos += frameLen;
    } else {
      pos++;
    }
  }

  if (emittedHere > 0) {
    // Una sola división u64 al final de todo el lote de tramas
    const endPts90k = (DemuxState.expectedAudioSamples * 90000) / <u64>DemuxState.audioSampleRate;
    DemuxState.expectedAudioPts90k = endPts90k;
    if (endPts90k > DemuxState.lastPts90k || (DemuxState.lastPts90k - endPts90k) > 900000) {
      DemuxState.lastPts90k = endPts90k;
    }
  }

  return pos;
}

function flushAudioPes(): void {
  const len = DemuxState.audioPesLen;
  if (len < 9) {
    DemuxState.audioPesLen = 0;
    return;
  }

  if (
    load<u8>(AUDIO_PES_PTR) != 0 ||
    load<u8>(AUDIO_PES_PTR + 1) != 0 ||
    load<u8>(AUDIO_PES_PTR + 2) != 1
  ) {
    DemuxState.audioPesLen = 0;
    return;
  }

  const flags2 = load<u8>(AUDIO_PES_PTR + 7);
  const hdrDataLen = <i32>load<u8>(AUDIO_PES_PTR + 8);
  const pos = 9 + hdrDataLen;
  if (pos >= len) {
    DemuxState.audioPesLen = 0;
    return;
  }

  const hasExplicitPts = (flags2 & 0x80) != 0 && len >= 14;
  let pts: u64 = DemuxState.expectedAudioPts90k;
  if (hasExplicitPts) {
    pts = unwrapPts90k(parseTimestamp90k(AUDIO_PES_PTR, 9));
  }

  scanAdtsFrames(AUDIO_PES_PTR, pos, len, pts, hasExplicitPts);
  DemuxState.audioPesLen = 0;
}

function validateAndGetSectionInfo(base: usize, secStart: i32, secTotalLen: i32): bool {
  if (secTotalLen < 8) return false;
  // Placeholder 0x00000000 usado por multiplexores sintéticos; cualquier CRC != 0 se valida contra MPEG-2 CRC32
  const crcOff = secStart + secTotalLen - 4;
  const crcWord =
    ((<u32>load<u8>(base + <usize>crcOff)) << 24) |
    ((<u32>load<u8>(base + <usize>(crcOff + 1))) << 16) |
    ((<u32>load<u8>(base + <usize>(crcOff + 2))) << 8) |
    <u32>load<u8>(base + <usize>(crcOff + 3));
  if (crcWord != 0 && mpeg2Crc32(base + <usize>secStart, secTotalLen) != 0) {
    return false;
  }
  return true;
}

function parsePatSection(base: usize, pos: i32, availEnd: i32): void {
  if (pos + 8 > availEnd) return;
  if (load<u8>(base + <usize>pos) != 0x00) return;

  const sectionLen =
    ((<i32>(load<u8>(base + <usize>(pos + 1)) & 0x0F)) << 8) |
    <i32>load<u8>(base + <usize>(pos + 2));
  const totalLen = 3 + sectionLen;
  if (sectionLen < 9 || pos + totalLen > availEnd) return;

  const verByte = load<u8>(base + <usize>(pos + 5));
  if ((verByte & 0x01) == 0) return;
  const version = <i32>((verByte >> 1) & 0x1F);
  if (version == DemuxState.patVersion && DemuxState.pmtPid >= 0) return;

  if (!validateAndGetSectionInfo(base, pos, totalLen)) return;

  const secEnd = pos + totalLen - 4;
  let p = pos + 8;
  while (p + 4 <= secEnd) {
    const progNum =
      ((<i32>load<u8>(base + <usize>p)) << 8) |
      <i32>load<u8>(base + <usize>(p + 1));
    const pid =
      ((<i32>(load<u8>(base + <usize>(p + 2)) & 0x1F)) << 8) |
      <i32>load<u8>(base + <usize>(p + 3));
    if (progNum != 0) {
      if (DemuxState.pmtPid != pid) {
        DemuxState.pmtPid = pid;
        DemuxState.pmtVersion = -1;
      }
      DemuxState.patVersion = version;
      return;
    }
    p += 4;
  }
}

function parsePmtSection(base: usize, pos: i32, availEnd: i32): void {
  if (pos + 12 > availEnd) return;
  if (load<u8>(base + <usize>pos) != 0x02) return;

  const sectionLen =
    ((<i32>(load<u8>(base + <usize>(pos + 1)) & 0x0F)) << 8) |
    <i32>load<u8>(base + <usize>(pos + 2));
  const totalLen = 3 + sectionLen;
  if (sectionLen < 13 || pos + totalLen > availEnd) return;

  const verByte = load<u8>(base + <usize>(pos + 5));
  if ((verByte & 0x01) == 0) return;
  const version = <i32>((verByte >> 1) & 0x1F);
  if (version == DemuxState.pmtVersion && (DemuxState.videoPid >= 0 || DemuxState.audioPid >= 0)) return;

  if (!validateAndGetSectionInfo(base, pos, totalLen)) return;

  const progInfoLen =
    ((<i32>(load<u8>(base + <usize>(pos + 10)) & 0x0F)) << 8) |
    <i32>load<u8>(base + <usize>(pos + 11));
  const secEnd = pos + totalLen - 4;
  let p = pos + 12 + progInfoLen;
  let foundVideo = false;
  let foundAudio = false;
  while (p + 5 <= secEnd) {
    const streamType = load<u8>(base + <usize>p);
    const elemPid =
      ((<i32>(load<u8>(base + <usize>(p + 1)) & 0x1F)) << 8) |
      <i32>load<u8>(base + <usize>(p + 2));
    const esInfoLen =
      ((<i32>(load<u8>(base + <usize>(p + 3)) & 0x0F)) << 8) |
      <i32>load<u8>(base + <usize>(p + 4));
    if (streamType == STREAM_TYPE_H264 && !foundVideo) {
      DemuxState.videoPid = elemPid;
      foundVideo = true;
    } else if (streamType == STREAM_TYPE_AAC && !foundAudio) {
      DemuxState.audioPid = elemPid;
      foundAudio = true;
    }
    p += 5 + esInfoLen;
  }
  if (foundVideo || foundAudio) {
    DemuxState.pmtVersion = version;
  }
}

function processPsiPacket(pid: i32, offset: i32, end: i32, pusi: bool, isPat: bool): void {
  if (pusi) {
    if (offset >= end) return;
    const ptrField = <i32>load<u8>(TS_INPUT_PTR + <usize>offset);
    const secStart = offset + 1 + ptrField;
    if (secStart + 3 > end) return;

    const sectionLen =
      ((<i32>(load<u8>(TS_INPUT_PTR + <usize>(secStart + 1)) & 0x0F)) << 8) |
      <i32>load<u8>(TS_INPUT_PTR + <usize>(secStart + 2));
    const totalLen = 3 + sectionLen;
    if (secStart + totalLen <= end) {
      // Caso común: sección completa dentro de 1 paquete TS (zero-copy)
      DemuxState.psiLen = 0;
      DemuxState.psiPid = -1;
      if (isPat) {
        parsePatSection(TS_INPUT_PTR, secStart, end);
      } else {
        parsePmtSection(TS_INPUT_PTR, secStart, end);
      }
      return;
    }

    // Sección PSI dividida en múltiples paquetes TS -> ensamblar en PSI_BUF_PTR
    const avail = end - secStart;
    if (totalLen <= PSI_BUF_CAP && PSI_BUF_OFFSET + <usize>PSI_BUF_CAP <= WORK_SIZE) {
      const copyLen = min(avail, totalLen);
      memory.copy(PSI_BUF_PTR, TS_INPUT_PTR + <usize>secStart, <usize>copyLen);
      DemuxState.psiPid = pid;
      DemuxState.psiTarget = totalLen;
      DemuxState.psiLen = copyLen;
    }
    return;
  }

  if (DemuxState.psiPid == pid && DemuxState.psiLen > 0 && DemuxState.psiLen < DemuxState.psiTarget) {
    const need = DemuxState.psiTarget - DemuxState.psiLen;
    const copyLen = min(end - offset, need);
    if (copyLen > 0) {
      memory.copy(PSI_BUF_PTR + <usize>DemuxState.psiLen, TS_INPUT_PTR + <usize>offset, <usize>copyLen);
      DemuxState.psiLen += copyLen;
    }
    if (DemuxState.psiLen >= DemuxState.psiTarget) {
      const total = DemuxState.psiLen;
      DemuxState.psiLen = 0;
      DemuxState.psiPid = -1;
      if (isPat) {
        parsePatSection(PSI_BUF_PTR, 0, total);
      } else {
        parsePmtSection(PSI_BUF_PTR, 0, total);
      }
    }
  }
}

export function demuxTsBuffer(byteLength: i32): void {
  DemuxState.beginSegment();

  let i = 0;
  while (i + TS_PACKET_SIZE <= byteLength) {
    const pktPtr = TS_INPUT_PTR + <usize>i;
    if (load<u8>(pktPtr) != TS_SYNC_BYTE) {
      i++;
      continue;
    }
    if (
      i + TS_PACKET_SIZE < byteLength &&
      load<u8>(pktPtr + <usize>TS_PACKET_SIZE) != TS_SYNC_BYTE
    ) {
      i++;
      continue;
    }

    DemuxState.processedPackets++;
    const b1 = <i32>load<u8>(pktPtr + 1);
    if ((b1 & 0x80) != 0) {
      // transport_error_indicator activo
      DemuxState.errorFlags |= ERR_TS_PACKET_LOSS;
      i += TS_PACKET_SIZE;
      continue;
    }

    const pusi = (b1 & 0x40) != 0;
    const pid = ((b1 & 0x1F) << 8) | <i32>load<u8>(pktPtr + 2);
    const b3 = <i32>load<u8>(pktPtr + 3);
    const afc = (b3 >> 4) & 0x03;
    const cc = b3 & 0x0F;

    let payloadOffset = i + 4;
    const packetEnd = i + TS_PACKET_SIZE;
    let hasDiscontinuity = false;

    if ((afc & 0x02) != 0) {
      if (payloadOffset >= packetEnd) {
        i += TS_PACKET_SIZE;
        continue;
      }
      const adaptLen = <i32>load<u8>(TS_INPUT_PTR + <usize>payloadOffset);
      if (adaptLen > 0 && payloadOffset + 1 < packetEnd) {
        hasDiscontinuity = (load<u8>(TS_INPUT_PTR + <usize>(payloadOffset + 1)) & 0x80) != 0;
      }
      payloadOffset += 1 + adaptLen;
    }

    if ((afc & 0x01) != 0 && payloadOffset < packetEnd && pid != 0x1FFF) {
      const payloadLen = packetEnd - payloadOffset;
      // Ordenado por frecuencia en 1080p: video (~90%), audio (~8%), PAT/PMT (~2%)
      if (pid == DemuxState.videoPid) {
        if (DemuxState.lastVideoCc >= 0 && !hasDiscontinuity) {
          if (cc == DemuxState.lastVideoCc) {
            i += TS_PACKET_SIZE;
            continue;
          }
          if (cc != ((DemuxState.lastVideoCc + 1) & 0x0F)) {
            DemuxState.errorFlags |= ERR_TS_PACKET_LOSS;
          }
        }
        DemuxState.lastVideoCc = cc;
        processVideoPacket(payloadOffset, payloadLen, pusi);
      } else if (pid == DemuxState.audioPid) {
        if (DemuxState.lastAudioCc >= 0 && !hasDiscontinuity) {
          if (cc == DemuxState.lastAudioCc) {
            i += TS_PACKET_SIZE;
            continue;
          }
          if (cc != ((DemuxState.lastAudioCc + 1) & 0x0F)) {
            DemuxState.errorFlags |= ERR_TS_PACKET_LOSS;
          }
        }
        DemuxState.lastAudioCc = cc;

        if (pusi && DemuxState.audioPesLen > 0) flushAudioPes();
        if (DemuxState.audioPesLen + payloadLen <= <i32>AUDIO_PES_SIZE) {
          memory.copy(
            AUDIO_PES_PTR + <usize>DemuxState.audioPesLen,
            TS_INPUT_PTR + <usize>payloadOffset,
            <usize>payloadLen,
          );
          DemuxState.audioPesLen += payloadLen;
        }
      } else if (pid == 0) {
        processPsiPacket(pid, payloadOffset, packetEnd, pusi, true);
      } else if (pid == DemuxState.pmtPid) {
        processPsiPacket(pid, payloadOffset, packetEnd, pusi, false);
      }
    }

    i += TS_PACKET_SIZE;
  }

  if (DemuxState.collectingVideoHdr) commitVideoPesHeader();
  if (DemuxState.videoPesLen > 0) {
    flushVideoPes(DemuxState.videoPesLen);
    DemuxState.videoPesLen = 0;
    DemuxState.auScanPos = 0;
  }
  if (DemuxState.audioPesLen > 0) flushAudioPes();
}

// Comparación exacta byte-a-byte de los 45 bytes de "com.apple.streaming.transportStreamTimestamp\0"
function matchesHlsTimestampOwner(ptr: usize, availLen: i32): bool {
  if (availLen < HLS_OWNER_LEN) return false;
  return memBytesEqual(ptr, HLS_OWNER_LEN, HLS_OWNER_PTR, HLS_OWNER_LEN);
}

@inline
function readU32BE(ptr: usize): i32 {
  return <i32>bswap<u32>(load<u32>(ptr));
}

@inline
function readSyncSafeU32(ptr: usize): i32 {
  return (
    ((<i32>(load<u8>(ptr) & 0x7F)) << 21) |
    ((<i32>(load<u8>(ptr + 1) & 0x7F)) << 14) |
    ((<i32>(load<u8>(ptr + 2) & 0x7F)) << 7) |
    <i32>(load<u8>(ptr + 3) & 0x7F)
  );
}

@inline
function readU64BE(ptr: usize): u64 {
  return bswap<u64>(load<u64>(ptr));
}

function deUnsyncId3Data(srcPtr: usize, srcLen: i32, dstPtr: usize, maxDst: i32): i32 {
  let out = 0;
  let i = 0;
  while (i < srcLen && out < maxDst) {
    const b = load<u8>(srcPtr + <usize>i);
    store<u8>(dstPtr + <usize>out, b);
    out++;
    if (b == 0xFF && i + 1 < srcLen && load<u8>(srcPtr + <usize>(i + 1)) == 0x00) {
      i += 2;
    } else {
      i++;
    }
  }
  return out;
}

// Soporte directo para segmentos AAC ADTS crudos (radios HLS y pistas EXT-X-MEDIA AUDIO)
export function demuxRawAacBuffer(byteLength: i32): void {
  DemuxState.beginSegment();
  DemuxState.videoPid = -1;
  DemuxState.audioPid = 0x0101;

  let start = 0;
  let hasExplicitPts = false;
  let initialPts90k: u64 = DemuxState.expectedAudioPts90k;

  // Saltar cabecera ID3v2 (v2.2 / v2.3 / v2.4) y extraer PTS 90kHz RFC 8216 si existe
  if (
    byteLength >= 10 &&
    load<u8>(TS_INPUT_PTR) == 0x49 && // 'I'
    load<u8>(TS_INPUT_PTR + 1) == 0x44 && // 'D'
    load<u8>(TS_INPUT_PTR + 2) == 0x33 // '3'
  ) {
    const verMajor = load<u8>(TS_INPUT_PTR + 3);
    const id3Flags = load<u8>(TS_INPUT_PTR + 5);
    const id3Size = readSyncSafeU32(TS_INPUT_PTR + 6);
    const tagEnd = min(byteLength, 10 + id3Size);
    start = tagEnd;
    if (verMajor >= 4 && (id3Flags & 0x10) != 0) {
      start = min(byteLength, tagEnd + 10);
    }

    if (verMajor >= 3) {
      const globalUnsync = (id3Flags & 0x80) != 0;
      let pos = 10;
      if ((id3Flags & 0x40) != 0 && pos + 4 <= tagEnd) {
        const extSize =
          verMajor >= 4
            ? readSyncSafeU32(TS_INPUT_PTR + <usize>pos)
            : readU32BE(TS_INPUT_PTR + <usize>pos);
        pos += max(4, extSize);
      }

      while (pos + 10 <= tagEnd) {
        const f0 = load<u8>(TS_INPUT_PTR + <usize>pos);
        if (f0 == 0) break;
        const frameId0 = f0;
        const frameId1 = load<u8>(TS_INPUT_PTR + <usize>(pos + 1));
        const frameId2 = load<u8>(TS_INPUT_PTR + <usize>(pos + 2));
        const frameId3 = load<u8>(TS_INPUT_PTR + <usize>(pos + 3));
        const frameSize =
          verMajor >= 4
            ? readSyncSafeU32(TS_INPUT_PTR + <usize>(pos + 4))
            : readU32BE(TS_INPUT_PTR + <usize>(pos + 4));
        const frameFlags2 = load<u8>(TS_INPUT_PTR + <usize>(pos + 9));
        if (frameSize <= 0 || pos + 10 + frameSize > tagEnd) break;

        if (
          frameId0 == 0x50 &&
          frameId1 == 0x52 &&
          frameId2 == 0x49 &&
          frameId3 == 0x56 &&
          frameSize >= 53
        ) {
          let dataPtr = TS_INPUT_PTR + <usize>(pos + 10);
          let dataLen = frameSize;
          const useUnsync = globalUnsync || (verMajor >= 4 && (frameFlags2 & 0x02) != 0);
          let savedScratch: usize = 0;
          if (useUnsync) {
            savedScratch = Arena.save();
            const cap = min(frameSize, 512);
            dataPtr = Arena.alloc(<usize>cap);
            dataLen = deUnsyncId3Data(TS_INPUT_PTR + <usize>(pos + 10), frameSize, dataPtr, cap);
          }

          if (dataLen >= 53 && matchesHlsTimestampOwner(dataPtr, dataLen)) {
            initialPts90k = unwrapPts90k(readU64BE(dataPtr + 45));
            hasExplicitPts = true;
            if (useUnsync) Arena.restore(savedScratch);
            break;
          }
          if (useUnsync) Arena.restore(savedScratch);
        }
        pos += 10 + frameSize;
      }
    }
  }

  // Reensamblar trama ADTS partida entre el segmento anterior y el actual
  if (DemuxState.adtsCarryLen > 0 && start < byteLength) {
    const carryLen = DemuxState.adtsCarryLen;
    const remBytes = byteLength - start;
    const prefixLen = min(remBytes, <i32>ADTS_CARRY_SIZE - carryLen);
    if (prefixLen > 0) {
      memory.copy(ADTS_CARRY_PTR + <usize>carryLen, TS_INPUT_PTR + <usize>start, <usize>prefixLen);
    }
    const carryTotal = carryLen + prefixLen;
    const consumed = scanAdtsFrames(
      ADTS_CARRY_PTR,
      0,
      carryTotal,
      initialPts90k,
      hasExplicitPts,
      carryLen,
    );
    if (consumed >= carryLen) {
      DemuxState.adtsCarryLen = 0;
      start += consumed - carryLen;
      hasExplicitPts = false;
    } else if (prefixLen == remBytes && carryTotal - consumed <= <i32>ADTS_CARRY_SIZE) {
      const remCarry = carryTotal - consumed;
      if (consumed > 0 && remCarry > 0) {
        memory.copy(ADTS_CARRY_PTR, ADTS_CARRY_PTR + <usize>consumed, <usize>remCarry);
      }
      DemuxState.adtsCarryLen = remCarry;
      return;
    } else {
      DemuxState.adtsCarryLen = 0;
    }
  }

  const endPos = scanAdtsFrames(TS_INPUT_PTR, start, byteLength, initialPts90k, hasExplicitPts);
  const tail = byteLength - endPos;
  if (
    tail > 0 &&
    tail <= <i32>ADTS_CARRY_SIZE &&
    DemuxState.audioSampleCount < MAX_AUDIO_SAMPLES &&
    DemuxState.audioMdatLen < <i32>AUDIO_MDAT_CAP &&
    (tail < 7 || load<u8>(TS_INPUT_PTR + <usize>endPos) == 0xFF)
  ) {
    memory.copy(ADTS_CARRY_PTR, TS_INPUT_PTR + <usize>endPos, <usize>tail);
    DemuxState.adtsCarryLen = tail;
  }
}
