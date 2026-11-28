import {
  AUDIO_MDAT_CAP,
  AUDIO_MDAT_PTR,
  AUDIO_PES_PTR,
  AUDIO_PES_SIZE,
  A_DUR_PTR,
  A_OFF_PTR,
  A_PTS_PTR,
  A_SIZE_PTR,
  MAX_AUDIO_SAMPLES,
  MAX_SPS_PPS_BYTES,
  MAX_VIDEO_SAMPLES,
  PPS_BUF_PTR,
  SPS_BUF_PTR,
  TS_INPUT_PTR,
  VIDEO_HDR_BUF_PTR,
  VIDEO_HDR_BUF_SIZE,
  VIDEO_MDAT_CAP,
  VIDEO_MDAT_PTR,
  VIDEO_PES_PTR,
  VIDEO_PES_SIZE,
  V_DTS_PTR,
  V_KEY_PTR,
  V_OFF_PTR,
  V_PTS_PTR,
  V_SIZE_PTR,
  wU32,
} from './arena';
import { SpsMetadata, parseSpsZeroAlloc } from './bitstream';

const TS_PACKET_SIZE: i32 = 188;
const TS_SYNC_BYTE: u8 = 0x47;
const STREAM_TYPE_H264: u8 = 0x1B;
const STREAM_TYPE_AAC: u8 = 0x0F;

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
  static lastPts90k: u64 = 0;
  static lastVideoPts90k: u64 = 0;
  static lastVideoDts90k: u64 = 0;
  static hasVideoDts: bool = false;
  static lastVideoDur: u32 = 3000;
  static expectedAudioPts90k: u64 = 0;

  static videoSampleCount: i32 = 0;
  static audioSampleCount: i32 = 0;
  static videoMdatLen: i32 = 0;
  static audioMdatLen: i32 = 0;

  static curAuActive: bool = false;
  static curAuHasPts: bool = false;
  static curAuHasDts: bool = false;
  static curAuPts90k: u64 = 0;
  static curAuDts90k: u64 = 0;
  static collectingVideoHdr: bool = false;
  static videoHdrLen: i32 = 0;
  static videoHdrTarget: i32 = 9;

  static reset(): void {
    DemuxState.pmtPid = -1;
    DemuxState.videoPid = -1;
    DemuxState.audioPid = -1;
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
    DemuxState.lastPts90k = 0;
    DemuxState.lastVideoPts90k = 0;
    DemuxState.lastVideoDts90k = 0;
    DemuxState.hasVideoDts = false;
    DemuxState.lastVideoDur = 3000;
    DemuxState.expectedAudioPts90k = 0;
    DemuxState.videoSampleCount = 0;
    DemuxState.audioSampleCount = 0;
    DemuxState.videoMdatLen = 0;
    DemuxState.audioMdatLen = 0;
    DemuxState.curAuActive = false;
    DemuxState.curAuHasPts = false;
    DemuxState.curAuHasDts = false;
    DemuxState.curAuPts90k = 0;
    DemuxState.curAuDts90k = 0;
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
    DemuxState.curAuActive = false;
    DemuxState.curAuHasPts = false;
    DemuxState.curAuHasDts = false;
    DemuxState.curAuPts90k = 0;
    DemuxState.curAuDts90k = 0;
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

function memBytesEqual(ptrA: usize, lenA: i32, ptrB: usize, lenB: i32): bool {
  if (lenA != lenB) return false;
  for (let i = 0; i < lenA; i++) {
    if (load<u8>(ptrA + <usize>i) != load<u8>(ptrB + <usize>i)) return false;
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
    return sampleState;
  }

  let nextState = sampleState;
  if (nalType == 5) {
    nextState |= 1; // isKeyframe bit
  }

  DemuxState.videoMdatLen = wU32(VIDEO_MDAT_PTR, DemuxState.videoMdatLen, <u32>naluLen);
  memory.copy(VIDEO_MDAT_PTR + <usize>DemuxState.videoMdatLen, nalPtr, <usize>naluLen);
  DemuxState.videoMdatLen += naluLen;
  return nextState;
}

function flushVideoPes(): void {
  const len = DemuxState.videoPesLen;
  if (len <= 0 || DemuxState.videoSampleCount >= MAX_VIDEO_SAMPLES) {
    DemuxState.videoPesLen = 0;
    DemuxState.curAuActive = false;
    DemuxState.curAuHasPts = false;
    DemuxState.curAuHasDts = false;
    return;
  }

  let pts: u64 = DemuxState.lastVideoPts90k;
  let dts: u64 = DemuxState.hasVideoDts ? DemuxState.lastVideoDts90k + <u64>DemuxState.lastVideoDur : pts;
  if (DemuxState.curAuHasPts) {
    pts = DemuxState.curAuPts90k;
    dts = DemuxState.curAuHasDts ? DemuxState.curAuDts90k : pts;
    DemuxState.lastVideoPts90k = pts;
    DemuxState.lastPts90k = pts;
  }
  if (DemuxState.hasVideoDts && dts < DemuxState.lastVideoDts90k) {
    // Prevent backward DTS jumps inside a continuous stream unless it is a huge discontinuity/wrap
    if (DemuxState.lastVideoDts90k - dts < 900000) {
      dts = DemuxState.lastVideoDts90k;
    }
  }
  DemuxState.lastVideoDts90k = dts;
  DemuxState.hasVideoDts = true;

  const sampleStartOffset = DemuxState.videoMdatLen;
  let sampleState = 0;
  let i = 0;
  let nalStart = -1;

  // Escaneo rápido Annex-B con salto de 3 bytes cuando byte[i+2] > 1
  while (i + 2 < len) {
    const b2 = load<u8>(VIDEO_PES_PTR + <usize>(i + 2));
    if (b2 > 1) {
      i += 3;
      continue;
    }

    let scLen = 0;
    if (b2 == 0) {
      if (
        i + 3 < len &&
        load<u8>(VIDEO_PES_PTR + <usize>i) == 0 &&
        load<u8>(VIDEO_PES_PTR + <usize>(i + 1)) == 0 &&
        load<u8>(VIDEO_PES_PTR + <usize>(i + 3)) == 1
      ) {
        scLen = 4;
      }
    } else if (
      load<u8>(VIDEO_PES_PTR + <usize>i) == 0 &&
      load<u8>(VIDEO_PES_PTR + <usize>(i + 1)) == 0
    ) {
      scLen = 3;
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

  // Never emit video frames before valid SPS + PPS are known (avoids invalid avcC in MSE)
  if (DemuxState.spsLen == 0 || DemuxState.ppsLen == 0) {
    DemuxState.videoMdatLen = sampleStartOffset;
    DemuxState.videoPesLen = 0;
    DemuxState.curAuActive = false;
    DemuxState.curAuHasPts = false;
    DemuxState.curAuHasDts = false;
    return;
  }

  const sampleSize = DemuxState.videoMdatLen - sampleStartOffset;
  if (sampleSize > 0) {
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

  DemuxState.videoPesLen = 0;
  DemuxState.curAuActive = false;
  DemuxState.curAuHasPts = false;
  DemuxState.curAuHasDts = false;
}

@inline
function appendVideoEsBytes(srcPtr: usize, len: i32): void {
  if (len <= 0) return;
  const avail = <i32>VIDEO_PES_SIZE - DemuxState.videoPesLen;
  const copyLen = min(len, avail);
  if (copyLen > 0) {
    memory.copy(
      VIDEO_PES_PTR + <usize>DemuxState.videoPesLen,
      srcPtr,
      <usize>copyLen,
    );
    DemuxState.videoPesLen += copyLen;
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
    pts = parseTimestamp90k(VIDEO_HDR_BUF_PTR, 9);
    dts = hasDts ? parseTimestamp90k(VIDEO_HDR_BUF_PTR, 14) : pts;
  }

  const esAvail = len - esStart;
  let startsWithSC = false;
  let nalType: i32 = -1;
  if (
    esAvail >= 4 &&
    load<u8>(VIDEO_HDR_BUF_PTR + <usize>esStart) == 0 &&
    load<u8>(VIDEO_HDR_BUF_PTR + <usize>(esStart + 1)) == 0 &&
    load<u8>(VIDEO_HDR_BUF_PTR + <usize>(esStart + 2)) == 1
  ) {
    startsWithSC = true;
    nalType = <i32>(load<u8>(VIDEO_HDR_BUF_PTR + <usize>(esStart + 3)) & 0x1F);
  } else if (
    esAvail >= 5 &&
    load<u8>(VIDEO_HDR_BUF_PTR + <usize>esStart) == 0 &&
    load<u8>(VIDEO_HDR_BUF_PTR + <usize>(esStart + 1)) == 0 &&
    load<u8>(VIDEO_HDR_BUF_PTR + <usize>(esStart + 2)) == 0 &&
    load<u8>(VIDEO_HDR_BUF_PTR + <usize>(esStart + 3)) == 1
  ) {
    startsWithSC = true;
    nalType = <i32>(load<u8>(VIDEO_HDR_BUF_PTR + <usize>(esStart + 4)) & 0x1F);
  }

  let isContinuation = false;
  if (DemuxState.videoPesLen > 0) {
    const sameTimestamp =
      hasPts &&
      DemuxState.curAuHasPts &&
      pts == DemuxState.curAuPts90k &&
      dts == DemuxState.curAuDts90k;
    isContinuation = !startsWithSC || (sameTimestamp && nalType != 9);
  }

  if (!isContinuation) {
    if (DemuxState.videoPesLen > 0) {
      flushVideoPes();
    }
    DemuxState.curAuHasPts = hasPts;
    DemuxState.curAuHasDts = hasDts;
    DemuxState.curAuPts90k = pts;
    DemuxState.curAuDts90k = dts;
  }

  DemuxState.curAuActive = true;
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
        let target = 9 + hdrDataLen + 5;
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

export function scanAdtsFrames(basePtr: usize, startPos: i32, endPos: i32, initialPts90k: u64): void {
  let pos = startPos;
  let emittedFrames: u64 = 0;

  while (pos + 7 <= endPos && DemuxState.audioSampleCount < MAX_AUDIO_SAMPLES) {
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
      }

      const rawLen = frameLen - adtsHdrLen;
      if (DemuxState.audioMdatLen + rawLen > <i32>AUDIO_MDAT_CAP) break;

      const sampleOff = DemuxState.audioMdatLen;
      memory.copy(AUDIO_MDAT_PTR + <usize>sampleOff, basePtr + <usize>(pos + adtsHdrLen), <usize>rawLen);
      DemuxState.audioMdatLen += rawLen;

      const framePts90k =
        initialPts90k + (emittedFrames * <u64>1024 * 90000) / <u64>DemuxState.audioSampleRate;

      const idx = DemuxState.audioSampleCount;
      store<u64>(A_PTS_PTR + (<usize>idx << 3), framePts90k);
      store<i32>(A_OFF_PTR + (<usize>idx << 2), sampleOff);
      store<i32>(A_SIZE_PTR + (<usize>idx << 2), rawLen);
      store<u32>(A_DUR_PTR + (<usize>idx << 2), 1024);
      DemuxState.audioSampleCount = idx + 1;

      emittedFrames++;
      const nextPts90k =
        initialPts90k + (emittedFrames * <u64>1024 * 90000) / <u64>DemuxState.audioSampleRate;
      DemuxState.expectedAudioPts90k = nextPts90k;
      DemuxState.lastPts90k = nextPts90k;
      pos += frameLen;
    } else {
      pos++;
    }
  }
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

  let pts: u64 = DemuxState.expectedAudioPts90k;
  if ((flags2 & 0x80) != 0 && len >= 14) {
    pts = parseTimestamp90k(AUDIO_PES_PTR, 9);
  }

  scanAdtsFrames(AUDIO_PES_PTR, pos, len, pts);
  DemuxState.audioPesLen = 0;
}

function parsePat(offset: i32, end: i32, pusi: bool): void {
  let pos = offset;
  if (pusi) {
    if (pos >= end) return;
    pos += 1 + <i32>load<u8>(TS_INPUT_PTR + <usize>pos);
  }
  if (pos + 8 > end) return;
  if (load<u8>(TS_INPUT_PTR + <usize>pos) != 0x00) return;
  const sectionLen =
    ((<i32>(load<u8>(TS_INPUT_PTR + <usize>(pos + 1)) & 0x0F)) << 8) |
    <i32>load<u8>(TS_INPUT_PTR + <usize>(pos + 2));
  const secEnd = min(end, pos + 3 + sectionLen - 4);
  let p = pos + 8;
  while (p + 4 <= secEnd) {
    const progNum =
      ((<i32>load<u8>(TS_INPUT_PTR + <usize>p)) << 8) |
      <i32>load<u8>(TS_INPUT_PTR + <usize>(p + 1));
    const pid =
      ((<i32>(load<u8>(TS_INPUT_PTR + <usize>(p + 2)) & 0x1F)) << 8) |
      <i32>load<u8>(TS_INPUT_PTR + <usize>(p + 3));
    if (progNum != 0) {
      DemuxState.pmtPid = pid;
      return;
    }
    p += 4;
  }
}

function parsePmt(offset: i32, end: i32, pusi: bool): void {
  let pos = offset;
  if (pusi) {
    if (pos >= end) return;
    pos += 1 + <i32>load<u8>(TS_INPUT_PTR + <usize>pos);
  }
  if (pos + 12 > end) return;
  if (load<u8>(TS_INPUT_PTR + <usize>pos) != 0x02) return;
  const sectionLen =
    ((<i32>(load<u8>(TS_INPUT_PTR + <usize>(pos + 1)) & 0x0F)) << 8) |
    <i32>load<u8>(TS_INPUT_PTR + <usize>(pos + 2));
  const progInfoLen =
    ((<i32>(load<u8>(TS_INPUT_PTR + <usize>(pos + 10)) & 0x0F)) << 8) |
    <i32>load<u8>(TS_INPUT_PTR + <usize>(pos + 11));
  const secEnd = min(end, pos + 3 + sectionLen - 4);
  let p = pos + 12 + progInfoLen;
  let foundVideo = false;
  let foundAudio = false;
  while (p + 5 <= secEnd) {
    const streamType = load<u8>(TS_INPUT_PTR + <usize>p);
    const elemPid =
      ((<i32>(load<u8>(TS_INPUT_PTR + <usize>(p + 1)) & 0x1F)) << 8) |
      <i32>load<u8>(TS_INPUT_PTR + <usize>(p + 2));
    const esInfoLen =
      ((<i32>(load<u8>(TS_INPUT_PTR + <usize>(p + 3)) & 0x0F)) << 8) |
      <i32>load<u8>(TS_INPUT_PTR + <usize>(p + 4));
    if (streamType == STREAM_TYPE_H264 && !foundVideo) {
      DemuxState.videoPid = elemPid;
      foundVideo = true;
    } else if (streamType == STREAM_TYPE_AAC && !foundAudio) {
      DemuxState.audioPid = elemPid;
      foundAudio = true;
    }
    p += 5 + esInfoLen;
  }
}

export function demuxTsBuffer(byteLength: i32): void {
  DemuxState.beginSegment();

  let i = 0;
  while (i + TS_PACKET_SIZE <= byteLength) {
    if (load<u8>(TS_INPUT_PTR + <usize>i) != TS_SYNC_BYTE) {
      i++;
      continue;
    }
    if (
      i + TS_PACKET_SIZE < byteLength &&
      load<u8>(TS_INPUT_PTR + <usize>(i + TS_PACKET_SIZE)) != TS_SYNC_BYTE
    ) {
      i++;
      continue;
    }

    DemuxState.processedPackets++;
    const b1 = load<u8>(TS_INPUT_PTR + <usize>(i + 1));
    const b2 = load<u8>(TS_INPUT_PTR + <usize>(i + 2));
    const b3 = load<u8>(TS_INPUT_PTR + <usize>(i + 3));

    const pusi = (b1 & 0x40) != 0;
    const pid = ((<i32>(b1 & 0x1F)) << 8) | <i32>b2;
    const afc = (b3 >> 4) & 0x03;

    let payloadOffset = i + 4;
    const packetEnd = i + TS_PACKET_SIZE;
    if ((afc & 0x02) != 0) {
      if (payloadOffset >= packetEnd) {
        i += TS_PACKET_SIZE;
        continue;
      }
      const adaptLen = <i32>load<u8>(TS_INPUT_PTR + <usize>payloadOffset);
      payloadOffset += 1 + adaptLen;
    }

    if ((afc & 0x01) != 0 && payloadOffset < packetEnd) {
      const payloadLen = packetEnd - payloadOffset;
      if (pid == 0) {
        parsePat(payloadOffset, packetEnd, pusi);
      } else if (DemuxState.pmtPid >= 0 && pid == DemuxState.pmtPid) {
        parsePmt(payloadOffset, packetEnd, pusi);
      } else if (DemuxState.videoPid >= 0 && pid == DemuxState.videoPid) {
        processVideoPacket(payloadOffset, payloadLen, pusi);
      } else if (DemuxState.audioPid >= 0 && pid == DemuxState.audioPid) {
        if (pusi && DemuxState.audioPesLen > 0) flushAudioPes();
        if (DemuxState.audioPesLen + payloadLen <= <i32>AUDIO_PES_SIZE) {
          memory.copy(
            AUDIO_PES_PTR + <usize>DemuxState.audioPesLen,
            TS_INPUT_PTR + <usize>payloadOffset,
            <usize>payloadLen,
          );
          DemuxState.audioPesLen += payloadLen;
        }
      }
    }

    i += TS_PACKET_SIZE;
  }

  if (DemuxState.collectingVideoHdr) commitVideoPesHeader();
  if (DemuxState.videoPesLen > 0) flushVideoPes();
  if (DemuxState.audioPesLen > 0) flushAudioPes();
}

// Compara payload con "com.apple.streaming.transportStreamTimestamp\0" (45 bytes)
function matchesHlsTimestampOwner(ptr: usize): bool {
  // Prefix rápido: "com.apple.streaming." + longitud exacta termina en \0
  if (
    load<u8>(ptr) != 0x63 || // 'c'
    load<u8>(ptr + 1) != 0x6F || // 'o'
    load<u8>(ptr + 2) != 0x6D || // 'm'
    load<u8>(ptr + 3) != 0x2E || // '.'
    load<u8>(ptr + 44) != 0x00 // '\0'
  ) {
    return false;
  }
  // Comparar "transportStreamTimestamp" en offsets [20..43]
  return (
    load<u8>(ptr + 20) == 0x74 && // 't'
    load<u8>(ptr + 29) == 0x53 && // 'S'
    load<u8>(ptr + 35) == 0x54 && // 'T'
    load<u8>(ptr + 40) == 0x74 && // 't'
    load<u8>(ptr + 43) == 0x70    // 'p'
  );
}

@inline
function readU32BE(ptr: usize): i32 {
  return (
    ((<i32>load<u8>(ptr)) << 24) |
    ((<i32>load<u8>(ptr + 1)) << 16) |
    ((<i32>load<u8>(ptr + 2)) << 8) |
    <i32>load<u8>(ptr + 3)
  );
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
  let val: u64 = 0;
  for (let b = 0; b < 8; b++) {
    val = (val << 8) | <u64>load<u8>(ptr + <usize>b);
  }
  return val;
}

// Soporte directo para segmentos AAC ADTS crudos (radios HLS y pistas EXT-X-MEDIA AUDIO)
export function demuxRawAacBuffer(byteLength: i32): void {
  DemuxState.beginSegment();
  DemuxState.videoPid = -1;
  DemuxState.audioPid = 0x0101;

  let start = 0;
  let initialPts90k: u64 = DemuxState.expectedAudioPts90k;

  // Saltar cabecera ID3v2 y extraer PTS 90kHz RFC 8216 (PRIV transportStreamTimestamp) si existe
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

    let pos = 10;
    // Saltar extended header si bit 6 activo
    if ((id3Flags & 0x40) != 0 && pos + 4 <= tagEnd) {
      const extSize = verMajor >= 4 ? readSyncSafeU32(TS_INPUT_PTR + <usize>pos) : readU32BE(TS_INPUT_PTR + <usize>pos);
      pos += max(4, extSize);
    }

    while (pos + 10 <= tagEnd) {
      const f0 = load<u8>(TS_INPUT_PTR + <usize>pos);
      if (f0 == 0) break; // padding ID3
      const frameId0 = f0;
      const frameId1 = load<u8>(TS_INPUT_PTR + <usize>(pos + 1));
      const frameId2 = load<u8>(TS_INPUT_PTR + <usize>(pos + 2));
      const frameId3 = load<u8>(TS_INPUT_PTR + <usize>(pos + 3));
      const frameSize =
        verMajor >= 4
          ? readSyncSafeU32(TS_INPUT_PTR + <usize>(pos + 4))
          : readU32BE(TS_INPUT_PTR + <usize>(pos + 4));
      if (frameSize <= 0 || pos + 10 + frameSize > tagEnd) break;

      // PRIV frame ('P','R','I','V') con 45B owner + 8B big-endian timestamp
      if (
        frameId0 == 0x50 &&
        frameId1 == 0x52 &&
        frameId2 == 0x49 &&
        frameId3 == 0x56 &&
        frameSize >= 53
      ) {
        const dataPtr = TS_INPUT_PTR + <usize>(pos + 10);
        if (matchesHlsTimestampOwner(dataPtr)) {
          initialPts90k = readU64BE(dataPtr + 45) & <u64>0x1FFFFFFFF;
          break;
        }
      }
      pos += 10 + frameSize;
    }
  }

  scanAdtsFrames(TS_INPUT_PTR, start, byteLength, initialPts90k);
}
