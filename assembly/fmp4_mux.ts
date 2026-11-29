import {
  AUDIO_MDAT_PTR,
  A_DUR_PTR,
  A_PTS_PTR,
  A_SIZE_PTR,
  ERR_MEDIA_OUT_OVERFLOW,
  INIT_OUT_PTR,
  MEDIA_OUT_CAP,
  MEDIA_OUT_PTR,
  MOOF_RESERVE,
  PPS_BUF_PTR,
  SPS_BUF_PTR,
  V_DTS_PTR,
  V_KEY_PTR,
  V_PTS_PTR,
  V_SIZE_PTR,
  patchU32,
  wCopy,
  wFourCC,
  wU16,
  wU24,
  wU32,
  wU64,
  wU8,
  wZeros,
} from './arena';
import { SpsMetadata } from './bitstream';
import { DemuxState } from './ts_demux';

export class MuxState {
  static seqNumber: u32 = 1;
  static initLen: i32 = 0;
  static mediaLen: i32 = 0;
  static mediaOffset: i32 = 0;
  static initBuilt: bool = false;
  static initHasVideo: bool = false;
  static initHasAudio: bool = false;
  static trackAdded: bool = false;

  static reset(): void {
    MuxState.seqNumber = 1;
    MuxState.initLen = 0;
    MuxState.mediaLen = 0;
    MuxState.mediaOffset = 0;
    MuxState.initBuilt = false;
    MuxState.initHasVideo = false;
    MuxState.initHasAudio = false;
    MuxState.trackAdded = false;
  }
}

@inline
function beginBox(base: usize, pos: i32, a: u8, b: u8, c: u8, d: u8): i32 {
  pos = wU32(base, pos, 0);
  return wFourCC(base, pos, a, b, c, d);
}

@inline
function endBox(base: usize, boxStart: i32, pos: i32): i32 {
  patchU32(base, boxStart, <u32>(pos - boxStart));
  return pos;
}

function writeVideoTrak(base: usize, pos: i32): i32 {
  const trakStart = pos;
  pos = beginBox(base, pos, 0x74, 0x72, 0x61, 0x6B);

  const tkhdStart = pos;
  pos = beginBox(base, pos, 0x74, 0x6B, 0x68, 0x64);
  pos = wU32(base, pos, 0x00000007);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 1);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = wZeros(base, pos, 8);
  pos = wU16(base, pos, 0);
  pos = wU16(base, pos, 0);
  pos = wU16(base, pos, 0);
  pos = wU16(base, pos, 0);
  pos = wU32(base, pos, 0x00010000); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0); pos = wU32(base, pos, 0x00010000); pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0x40000000);
  pos = wU32(base, pos, <u32>SpsMetadata.width << 16);
  pos = wU32(base, pos, <u32>SpsMetadata.height << 16);
  pos = endBox(base, tkhdStart, pos);

  const mdiaStart = pos;
  pos = beginBox(base, pos, 0x6D, 0x64, 0x69, 0x61);

  const mdhdStart = pos;
  pos = beginBox(base, pos, 0x6D, 0x64, 0x68, 0x64);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 90000);
  pos = wU32(base, pos, 0);
  pos = wU16(base, pos, 0x55C4);
  pos = wU16(base, pos, 0);
  pos = endBox(base, mdhdStart, pos);

  const hdlrStart = pos;
  pos = beginBox(base, pos, 0x68, 0x64, 0x6C, 0x72);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = wFourCC(base, pos, 0x76, 0x69, 0x64, 0x65); // vide
  pos = wZeros(base, pos, 12);
  pos = wU8(base, pos, 0);
  pos = endBox(base, hdlrStart, pos);

  const minfStart = pos;
  pos = beginBox(base, pos, 0x6D, 0x69, 0x6E, 0x66);

  const vmhdStart = pos;
  pos = beginBox(base, pos, 0x76, 0x6D, 0x68, 0x64);
  pos = wU32(base, pos, 1);
  pos = wZeros(base, pos, 8);
  pos = endBox(base, vmhdStart, pos);

  const dinfStart = pos;
  pos = beginBox(base, pos, 0x64, 0x69, 0x6E, 0x66);
  const drefStart = pos;
  pos = beginBox(base, pos, 0x64, 0x72, 0x65, 0x66);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 1);
  const urlStart = pos;
  pos = beginBox(base, pos, 0x75, 0x72, 0x6C, 0x20);
  pos = wU32(base, pos, 1);
  pos = endBox(base, urlStart, pos);
  pos = endBox(base, drefStart, pos);
  pos = endBox(base, dinfStart, pos);

  const stblStart = pos;
  pos = beginBox(base, pos, 0x73, 0x74, 0x62, 0x6C);

  const stsdStart = pos;
  pos = beginBox(base, pos, 0x73, 0x74, 0x73, 0x64);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 1);

  const avc1Start = pos;
  pos = beginBox(base, pos, 0x61, 0x76, 0x63, 0x31);
  pos = wZeros(base, pos, 6);
  pos = wU16(base, pos, 1);
  pos = wZeros(base, pos, 16);
  pos = wU16(base, pos, <u32>SpsMetadata.width);
  pos = wU16(base, pos, <u32>SpsMetadata.height);
  pos = wU32(base, pos, 0x00480000);
  pos = wU32(base, pos, 0x00480000);
  pos = wU32(base, pos, 0);
  pos = wU16(base, pos, 1);
  pos = wZeros(base, pos, 32);
  pos = wU16(base, pos, 0x0018);
  pos = wU16(base, pos, 0xFFFF);

  const avcCStart = pos;
  pos = beginBox(base, pos, 0x61, 0x76, 0x63, 0x43);
  pos = wU8(base, pos, 1);
  pos = wU8(base, pos, <u32>SpsMetadata.profile);
  pos = wU8(base, pos, <u32>SpsMetadata.compat);
  pos = wU8(base, pos, <u32>SpsMetadata.level);
  pos = wU8(base, pos, 0xFF);
  if (DemuxState.spsLen > 0) {
    pos = wU8(base, pos, 0xE1);
    pos = wU16(base, pos, <u32>DemuxState.spsLen);
    pos = wCopy(base, pos, SPS_BUF_PTR, DemuxState.spsLen);
  } else {
    pos = wU8(base, pos, 0xE0);
  }
  if (DemuxState.ppsLen > 0) {
    pos = wU8(base, pos, 1);
    pos = wU16(base, pos, <u32>DemuxState.ppsLen);
    pos = wCopy(base, pos, PPS_BUF_PTR, DemuxState.ppsLen);
  } else {
    pos = wU8(base, pos, 0);
  }
  pos = endBox(base, avcCStart, pos);
  pos = endBox(base, avc1Start, pos);
  pos = endBox(base, stsdStart, pos);

  const sttsStart = pos; pos = beginBox(base, pos, 0x73, 0x74, 0x74, 0x73); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = endBox(base, sttsStart, pos);
  const stscStart = pos; pos = beginBox(base, pos, 0x73, 0x74, 0x73, 0x63); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = endBox(base, stscStart, pos);
  const stszStart = pos; pos = beginBox(base, pos, 0x73, 0x74, 0x73, 0x7A); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = endBox(base, stszStart, pos);
  const stcoStart = pos; pos = beginBox(base, pos, 0x73, 0x74, 0x63, 0x6F); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = endBox(base, stcoStart, pos);

  pos = endBox(base, stblStart, pos);
  pos = endBox(base, minfStart, pos);
  pos = endBox(base, mdiaStart, pos);
  return endBox(base, trakStart, pos);
}

function writeAudioTrak(base: usize, pos: i32): i32 {
  const trakStart = pos;
  pos = beginBox(base, pos, 0x74, 0x72, 0x61, 0x6B);

  const tkhdStart = pos;
  pos = beginBox(base, pos, 0x74, 0x6B, 0x68, 0x64);
  pos = wU32(base, pos, 0x00000007);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 2);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = wZeros(base, pos, 8);
  pos = wU16(base, pos, 0);
  pos = wU16(base, pos, 0);
  pos = wU16(base, pos, 0x0100);
  pos = wU16(base, pos, 0);
  pos = wU32(base, pos, 0x00010000); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0); pos = wU32(base, pos, 0x00010000); pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0x40000000);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = endBox(base, tkhdStart, pos);

  const mdiaStart = pos;
  pos = beginBox(base, pos, 0x6D, 0x64, 0x69, 0x61);

  const mdhdStart = pos;
  pos = beginBox(base, pos, 0x6D, 0x64, 0x68, 0x64);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, <u32>DemuxState.audioSampleRate);
  pos = wU32(base, pos, 0);
  pos = wU16(base, pos, 0x55C4);
  pos = wU16(base, pos, 0);
  pos = endBox(base, mdhdStart, pos);

  const hdlrStart = pos;
  pos = beginBox(base, pos, 0x68, 0x64, 0x6C, 0x72);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = wFourCC(base, pos, 0x73, 0x6F, 0x75, 0x6E); // soun
  pos = wZeros(base, pos, 12);
  pos = wU8(base, pos, 0);
  pos = endBox(base, hdlrStart, pos);

  const minfStart = pos;
  pos = beginBox(base, pos, 0x6D, 0x69, 0x6E, 0x66);

  const smhdStart = pos;
  pos = beginBox(base, pos, 0x73, 0x6D, 0x68, 0x64);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = endBox(base, smhdStart, pos);

  const dinfStart = pos;
  pos = beginBox(base, pos, 0x64, 0x69, 0x6E, 0x66);
  const drefStart = pos;
  pos = beginBox(base, pos, 0x64, 0x72, 0x65, 0x66);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 1);
  const urlStart = pos;
  pos = beginBox(base, pos, 0x75, 0x72, 0x6C, 0x20);
  pos = wU32(base, pos, 1);
  pos = endBox(base, urlStart, pos);
  pos = endBox(base, drefStart, pos);
  pos = endBox(base, dinfStart, pos);

  const stblStart = pos;
  pos = beginBox(base, pos, 0x73, 0x74, 0x62, 0x6C);

  const stsdStart = pos;
  pos = beginBox(base, pos, 0x73, 0x74, 0x73, 0x64);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 1);

  const mp4aStart = pos;
  pos = beginBox(base, pos, 0x6D, 0x70, 0x34, 0x61);
  pos = wZeros(base, pos, 6);
  pos = wU16(base, pos, 1);
  pos = wZeros(base, pos, 8);
  pos = wU16(base, pos, <u32>DemuxState.audioChannels);
  pos = wU16(base, pos, 16);
  pos = wZeros(base, pos, 4);
  pos = wU32(base, pos, <u32>min(DemuxState.audioSampleRate, 65535) << 16);

  const esdsStart = pos;
  pos = beginBox(base, pos, 0x65, 0x73, 0x64, 0x73);
  pos = wU32(base, pos, 0);
  pos = wU8(base, pos, 0x03); pos = wU8(base, pos, 25);
  pos = wU16(base, pos, 2);
  pos = wU8(base, pos, 0);
  pos = wU8(base, pos, 0x04); pos = wU8(base, pos, 17);
  pos = wU8(base, pos, 0x40);
  pos = wU8(base, pos, 0x15);
  pos = wU24(base, pos, 0);
  pos = wU32(base, pos, 128000);
  pos = wU32(base, pos, 128000);
  const asc =
    (<u32>(DemuxState.audioProfile & 0x1F) << 11) |
    (<u32>(DemuxState.audioFreqIdx & 0x0F) << 7) |
    (<u32>(DemuxState.audioChannels & 0x0F) << 3);
  pos = wU8(base, pos, 0x05); pos = wU8(base, pos, 2);
  pos = wU16(base, pos, asc);
  pos = wU8(base, pos, 0x06); pos = wU8(base, pos, 1); pos = wU8(base, pos, 0x02);
  pos = endBox(base, esdsStart, pos);

  pos = endBox(base, mp4aStart, pos);
  pos = endBox(base, stsdStart, pos);

  const sttsStart = pos; pos = beginBox(base, pos, 0x73, 0x74, 0x74, 0x73); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = endBox(base, sttsStart, pos);
  const stscStart = pos; pos = beginBox(base, pos, 0x73, 0x74, 0x73, 0x63); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = endBox(base, stscStart, pos);
  const stszStart = pos; pos = beginBox(base, pos, 0x73, 0x74, 0x73, 0x7A); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = endBox(base, stszStart, pos);
  const stcoStart = pos; pos = beginBox(base, pos, 0x73, 0x74, 0x63, 0x6F); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = endBox(base, stcoStart, pos);

  pos = endBox(base, stblStart, pos);
  pos = endBox(base, minfStart, pos);
  pos = endBox(base, mdiaStart, pos);
  return endBox(base, trakStart, pos);
}

export function buildInitSegmentZeroAlloc(hasVideo: bool, hasAudio: bool): void {
  const base = INIT_OUT_PTR;
  let pos = 0;

  const ftypStart = pos;
  pos = beginBox(base, pos, 0x66, 0x74, 0x79, 0x70);
  pos = wFourCC(base, pos, 0x69, 0x73, 0x6F, 0x35);
  pos = wU32(base, pos, 1);
  pos = wFourCC(base, pos, 0x69, 0x73, 0x6F, 0x35);
  if (hasVideo) {
    pos = wFourCC(base, pos, 0x61, 0x76, 0x63, 0x31); // avc1
  } else {
    pos = wFourCC(base, pos, 0x6D, 0x70, 0x34, 0x31); // mp41
  }
  pos = endBox(base, ftypStart, pos);

  const moovStart = pos;
  pos = beginBox(base, pos, 0x6D, 0x6F, 0x6F, 0x76);

  const mvhdStart = pos;
  pos = beginBox(base, pos, 0x6D, 0x76, 0x68, 0x64);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 1000);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0x00010000);
  pos = wU16(base, pos, 0x0100);
  pos = wZeros(base, pos, 10);
  pos = wU32(base, pos, 0x00010000); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0); pos = wU32(base, pos, 0x00010000); pos = wU32(base, pos, 0);
  pos = wU32(base, pos, 0); pos = wU32(base, pos, 0); pos = wU32(base, pos, 0x40000000);
  pos = wZeros(base, pos, 24);
  pos = wU32(base, pos, 3);
  pos = endBox(base, mvhdStart, pos);

  if (hasVideo) pos = writeVideoTrak(base, pos);
  if (hasAudio) pos = writeAudioTrak(base, pos);

  const mvexStart = pos;
  pos = beginBox(base, pos, 0x6D, 0x76, 0x65, 0x78);
  if (hasVideo) {
    const trexStart = pos;
    pos = beginBox(base, pos, 0x74, 0x72, 0x65, 0x78);
    pos = wU32(base, pos, 0);
    pos = wU32(base, pos, 1);
    pos = wU32(base, pos, 1);
    pos = wU32(base, pos, 0);
    pos = wU32(base, pos, 0);
    pos = wU32(base, pos, 0x00010000);
    pos = endBox(base, trexStart, pos);
  }
  if (hasAudio) {
    const trexStart = pos;
    pos = beginBox(base, pos, 0x74, 0x72, 0x65, 0x78);
    pos = wU32(base, pos, 0);
    pos = wU32(base, pos, 2);
    pos = wU32(base, pos, 1);
    pos = wU32(base, pos, 0);
    pos = wU32(base, pos, 0);
    pos = wU32(base, pos, 0x00010000);
    pos = endBox(base, trexStart, pos);
  }
  pos = endBox(base, mvexStart, pos);
  pos = endBox(base, moovStart, pos);

  DemuxState.initDirty = false;
  MuxState.initBuilt = true;
  MuxState.initHasVideo = hasVideo;
  MuxState.initHasAudio = hasAudio;
  MuxState.initLen = pos;
}

export function buildMediaSegmentZeroAlloc(includeVideo: bool, includeAudio: bool): void {
  const vCount = DemuxState.videoSampleCount;
  const aCount = DemuxState.audioSampleCount;
  const hasVideo = includeVideo && vCount > 0;
  const hasAudio = includeAudio && aCount > 0;
  if (!hasVideo && !hasAudio) {
    MuxState.mediaLen = 0;
    MuxState.mediaOffset = 0;
    return;
  }

  // Construimos moof en MEDIA_OUT_PTR + 0; video payload ya reside zero-copy en MEDIA_OUT_PTR + MOOF_RESERVE
  const base = MEDIA_OUT_PTR;
  let pos = 0;
  const moofStart = pos;
  pos = beginBox(base, pos, 0x6D, 0x6F, 0x6F, 0x66);

  const mfhdStart = pos;
  pos = beginBox(base, pos, 0x6D, 0x66, 0x68, 0x64);
  pos = wU32(base, pos, 0);
  pos = wU32(base, pos, MuxState.seqNumber++);
  pos = endBox(base, mfhdStart, pos);

  let videoDataOffsetPatch = -1;
  let audioDataOffsetPatch = -1;

  if (hasVideo) {
    const trafStart = pos;
    pos = beginBox(base, pos, 0x74, 0x72, 0x61, 0x66);

    const tfhdStart = pos;
    pos = beginBox(base, pos, 0x74, 0x66, 0x68, 0x64);
    pos = wU32(base, pos, 0x00020000);
    pos = wU32(base, pos, 1);
    pos = endBox(base, tfhdStart, pos);

    const baseDts = load<u64>(V_DTS_PTR);
    const tfdtStart = pos;
    pos = beginBox(base, pos, 0x74, 0x66, 0x64, 0x74);
    pos = wU32(base, pos, 0x01000000);
    pos = wU64(base, pos, baseDts);
    pos = endBox(base, tfdtStart, pos);

    // trun v1 (0x01000F01) permite sample_composition_time_offset i32 con signo (B-frames PTS < DTS)
    const trunStart = pos;
    pos = beginBox(base, pos, 0x74, 0x72, 0x75, 0x6E);
    pos = wU32(base, pos, 0x01000F01);
    pos = wU32(base, pos, <u32>vCount);
    videoDataOffsetPatch = pos;
    pos = wU32(base, pos, 0);

    // Pase fusionado de duración + CTS sin deriva sobre cursorDts
    let cursorDts: u64 = baseDts;
    let lastDur: u32 = DemuxState.lastVideoDur;
    for (let i = 0; i < vCount; i++) {
      let dur: u32 = lastDur;
      if (i + 1 < vCount) {
        const nxtDts = load<u64>(V_DTS_PTR + (<usize>(i + 1) << 3));
        if (nxtDts > cursorDts) {
          const diff = nxtDts - cursorDts;
          if (diff < 90000) {
            dur = <u32>diff;
            lastDur = dur;
            DemuxState.lastVideoDur = dur;
          }
        }
      }

      const sz = load<u32>(V_SIZE_PTR + (<usize>i << 2));
      const isKey = load<u8>(V_KEY_PTR + <usize>i) != 0;
      const pts = load<u64>(V_PTS_PTR + (<usize>i << 3));
      const rawCts: i64 = <i64>pts - <i64>cursorDts;
      const cts: i32 = rawCts > -900000 && rawCts < 900000 ? <i32>rawCts : 0;

      pos = wU32(base, pos, dur);
      pos = wU32(base, pos, sz);
      // Little-endian de 0x02000000 (keyframe) / 0x01010000 (non-key) para evitar bswap en bucle caliente
      store<u32>(base + <usize>pos, isKey ? 0x00000002 : 0x00000101);
      pos += 4;
      pos = wU32(base, pos, <u32>cts);

      cursorDts += <u64>dur;
    }

    pos = endBox(base, trunStart, pos);
    pos = endBox(base, trafStart, pos);
  }

  if (hasAudio) {
    const trafStart = pos;
    pos = beginBox(base, pos, 0x74, 0x72, 0x61, 0x66);

    const tfhdStart = pos;
    pos = beginBox(base, pos, 0x74, 0x66, 0x68, 0x64);
    pos = wU32(base, pos, 0x00020000);
    pos = wU32(base, pos, 2);
    pos = endBox(base, tfhdStart, pos);

    const tfdtStart = pos;
    pos = beginBox(base, pos, 0x74, 0x66, 0x64, 0x74);
    pos = wU32(base, pos, 0x01000000);
    const baseAudioTime = DemuxState.hasAudioClock
      ? DemuxState.firstAudioTimeSamples
      : (load<u64>(A_PTS_PTR) * <u64>DemuxState.audioSampleRate) / 90000;
    pos = wU64(base, pos, baseAudioTime);
    pos = endBox(base, tfdtStart, pos);

    const trunStart = pos;
    pos = beginBox(base, pos, 0x74, 0x72, 0x75, 0x6E);
    pos = wU32(base, pos, 0x00000301);
    pos = wU32(base, pos, <u32>aCount);
    audioDataOffsetPatch = pos;
    pos = wU32(base, pos, 0);

    for (let i = 0; i < aCount; i++) {
      pos = wU32(base, pos, load<u32>(A_DUR_PTR + (<usize>i << 2)));
      pos = wU32(base, pos, load<u32>(A_SIZE_PTR + (<usize>i << 2)));
    }

    pos = endBox(base, trunStart, pos);
    pos = endBox(base, trafStart, pos);
  }

  pos = endBox(base, moofStart, pos);
  const moofSize = pos - moofStart;

  const videoPayloadBytes = hasVideo ? DemuxState.videoMdatLen : 0;
  const audioPayloadBytes = hasAudio ? DemuxState.audioMdatLen : 0;
  const payloadBytes = videoPayloadBytes + audioPayloadBytes;

  if (moofSize + 8 > <i32>MOOF_RESERVE || <i32>MOOF_RESERVE + payloadBytes > <i32>MEDIA_OUT_CAP) {
    DemuxState.errorFlags |= ERR_MEDIA_OUT_OVERFLOW;
    MuxState.mediaLen = 0;
    MuxState.mediaOffset = 0;
    return;
  }

  if (videoDataOffsetPatch >= 0) {
    patchU32(base, videoDataOffsetPatch, <u32>(moofSize + 8));
  }
  if (audioDataOffsetPatch >= 0) {
    patchU32(base, audioDataOffsetPatch, <u32>(moofSize + 8 + videoPayloadBytes));
  }

  // Ensambla [moof][8B mdat hdr] justo antes de MOOF_RESERVE sin copiar video payload
  const mdatHdrOff = <i32>MOOF_RESERVE - 8;
  const finalMoofOff = mdatHdrOff - moofSize;
  wU32(base, mdatHdrOff, <u32>(8 + payloadBytes));
  wFourCC(base, mdatHdrOff + 4, 0x6D, 0x64, 0x61, 0x74);

  if (hasAudio && audioPayloadBytes > 0) {
    memory.copy(
      base + MOOF_RESERVE + <usize>videoPayloadBytes,
      AUDIO_MDAT_PTR,
      <usize>audioPayloadBytes,
    );
  }
  if (finalMoofOff > 0) {
    memory.copy(base + <usize>finalMoofOff, base, <usize>moofSize);
  }

  MuxState.mediaOffset = finalMoofOff;
  MuxState.mediaLen = moofSize + 8 + payloadBytes;
}
