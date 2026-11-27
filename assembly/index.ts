// Entry point modular de stream-wasm HLS / MPEG-TS / Audio Radio WASM Engine (Zero-Alloc Arena)

import {
  A_PTS_PTR,
  Arena,
  INIT_OUT_PTR,
  IN_BYTE_LENGTH,
  IN_MODE_FLAGS,
  MAX_SPECTRUM_BINS,
  MEDIA_OUT_PTR,
  OUT_AUDIO_PID,
  OUT_AUDIO_PROFILE,
  OUT_AVC_CODEC,
  OUT_CHANNELS,
  OUT_FIRST_PTS_MS,
  OUT_HAS_OUTPUT,
  OUT_HEIGHT,
  OUT_INIT_LEN,
  OUT_KEYFRAMES,
  OUT_LAST_PTS_MS,
  OUT_MEDIA_LEN,
  OUT_PACKETS,
  OUT_SAMPLE_RATE,
  OUT_VIDEO_PID,
  OUT_WIDTH,
  PARAM_IN_PTR,
  PARAM_OUT_PTR,
  SPECTRUM_OUT_PTR,
  TS_INPUT_PTR,
  TS_INPUT_SIZE,
  V_DTS_PTR,
} from './arena';
import { SpsMetadata, crc32Ptr } from './bitstream';
import { MuxState, buildInitSegmentZeroAlloc, buildMediaSegmentZeroAlloc } from './fmp4_mux';
import { DemuxState, demuxRawAacBuffer, demuxTsBuffer } from './ts_demux';

export function getParamInPtr(): usize { return PARAM_IN_PTR; }
export function getParamOutPtr(): usize { return PARAM_OUT_PTR; }
export function getInputPtr(): usize { return TS_INPUT_PTR; }
export function getMaxInputSize(): i32 { return <i32>TS_INPUT_SIZE; }
export function getSpectrumOutPtr(): usize { return SPECTRUM_OUT_PTR; }

export function resetState(): void {
  DemuxState.reset();
  MuxState.reset();
  Arena.reset();
}

export function secure_wipe(): void {
  Arena.wipe();
  DemuxState.reset();
  MuxState.reset();
}

export function crc32(ptr: usize, len: i32): u32 {
  return crc32Ptr(ptr, len);
}

export function computeThroughputKbps(bytes: i32, durationMs: f64): f64 {
  if (durationMs <= 0.0) return 0.0;
  return (<f64>bytes * 8.0) / durationMs;
}

// Procesa un segmento TS (mode=0) o AAC ADTS crudo (mode=1) desde TS_INPUT_PTR y vuelca resultados en PARAM_OUT_PTR
function finalizeRemux(): i32 {
  const validVideoConfig = DemuxState.spsLen > 0 && DemuxState.ppsLen > 0;
  const hasVideo = DemuxState.videoSampleCount > 0 && validVideoConfig;
  const hasAudio = DemuxState.audioSampleCount > 0;

  let initReady = false;
  if (!MuxState.initBuilt) {
    if (hasVideo || hasAudio) {
      buildInitSegmentZeroAlloc(hasVideo, hasAudio);
      initReady = true;
      buildMediaSegmentZeroAlloc(MuxState.initHasVideo, MuxState.initHasAudio);
    } else {
      MuxState.mediaLen = 0;
    }
  } else {
    const nextHasVideo = MuxState.initHasVideo || hasVideo;
    const nextHasAudio = MuxState.initHasAudio || hasAudio;
    const trackAdded =
      (nextHasVideo != MuxState.initHasVideo) || (nextHasAudio != MuxState.initHasAudio);
    if ((DemuxState.initDirty || trackAdded) && (hasVideo || hasAudio)) {
      buildInitSegmentZeroAlloc(nextHasVideo, nextHasAudio);
      initReady = true;
    }
    buildMediaSegmentZeroAlloc(MuxState.initHasVideo, MuxState.initHasAudio);
  }

  const hasOutput: i32 = MuxState.mediaLen > 0 ? 1 : 0;
  const avcCode: i32 =
    ((<i32>SpsMetadata.profile) << 16) |
    ((<i32>SpsMetadata.compat) << 8) |
    <i32>SpsMetadata.level;

  const outVideoPid: i32 = MuxState.initHasVideo ? DemuxState.videoPid : -1;
  const outAudioPid: i32 = MuxState.initHasAudio ? DemuxState.audioPid : -1;
  let firstPts90k: u64 = DemuxState.lastPts90k;
  if (hasVideo) {
    firstPts90k = load<u64>(V_DTS_PTR);
  } else if (hasAudio) {
    firstPts90k = load<u64>(A_PTS_PTR);
  }

  store<i32>(PARAM_OUT_PTR + OUT_HAS_OUTPUT, hasOutput);
  store<i32>(PARAM_OUT_PTR + OUT_INIT_LEN, initReady ? MuxState.initLen : 0);
  store<i32>(PARAM_OUT_PTR + OUT_MEDIA_LEN, MuxState.mediaLen);
  store<i32>(PARAM_OUT_PTR + OUT_VIDEO_PID, outVideoPid);
  store<i32>(PARAM_OUT_PTR + OUT_AUDIO_PID, outAudioPid);
  store<i32>(PARAM_OUT_PTR + OUT_WIDTH, MuxState.initHasVideo ? SpsMetadata.width : 0);
  store<i32>(PARAM_OUT_PTR + OUT_HEIGHT, MuxState.initHasVideo ? SpsMetadata.height : 0);
  store<i32>(PARAM_OUT_PTR + OUT_SAMPLE_RATE, DemuxState.audioSampleRate);
  store<i32>(PARAM_OUT_PTR + OUT_CHANNELS, DemuxState.audioChannels);
  store<i32>(PARAM_OUT_PTR + OUT_PACKETS, DemuxState.processedPackets);
  store<i32>(PARAM_OUT_PTR + OUT_KEYFRAMES, DemuxState.keyframeCount);
  store<i32>(PARAM_OUT_PTR + OUT_AVC_CODEC, avcCode);
  store<i32>(PARAM_OUT_PTR + OUT_AUDIO_PROFILE, DemuxState.audioProfile);
  store<f64>(PARAM_OUT_PTR + OUT_LAST_PTS_MS, <f64>DemuxState.lastPts90k / 90.0);
  store<f64>(PARAM_OUT_PTR + OUT_FIRST_PTS_MS, <f64>firstPts90k / 90.0);

  return hasOutput;
}

export function runRemuxFromParams(): i32 {
  const byteLength = load<i32>(PARAM_IN_PTR + IN_BYTE_LENGTH);
  const mode = load<i32>(PARAM_IN_PTR + IN_MODE_FLAGS);
  if (byteLength <= 0 || byteLength > <i32>TS_INPUT_SIZE) {
    store<i32>(PARAM_OUT_PTR + OUT_HAS_OUTPUT, 0);
    return 0;
  }

  if (mode == 1) {
    demuxRawAacBuffer(byteLength);
  } else {
    demuxTsBuffer(byteLength);
  }
  return finalizeRemux();
}

// Compatibilidad directa por argumentos
export function remuxTsSegment(byteLength: i32): i32 {
  store<i32>(PARAM_IN_PTR + IN_BYTE_LENGTH, byteLength);
  store<i32>(PARAM_IN_PTR + IN_MODE_FLAGS, 0);
  return runRemuxFromParams();
}

export function remuxAacSegment(byteLength: i32): i32 {
  store<i32>(PARAM_IN_PTR + IN_BYTE_LENGTH, byteLength);
  store<i32>(PARAM_IN_PTR + IN_MODE_FLAGS, 1);
  return runRemuxFromParams();
}

// Normaliza y suaviza barras de espectro de audio (en TS_INPUT_PTR como u8 FFT bins -> f32 en SPECTRUM_OUT_PTR)
export function computeSpectrumBars(fftBinCount: i32, outBarCount: i32): void {
  const bars = min(outBarCount, MAX_SPECTRUM_BINS);
  if (bars <= 0 || fftBinCount <= 0) return;
  const usableBins = max(1, (fftBinCount * 3) / 4);

  for (let b = 0; b < bars; b++) {
    const startBin = (b * usableBins) / bars;
    const endBin = max(startBin + 1, ((b + 1) * usableBins) / bars);
    let sum: f32 = 0.0;
    let count: i32 = 0;
    for (let k = startBin; k < endBin && k < fftBinCount; k++) {
      sum += <f32>load<u8>(TS_INPUT_PTR + <usize>k) / 255.0;
      count++;
    }
    const target: f32 = count > 0 ? sum / <f32>count : 0.0;
    const prev = load<f32>(SPECTRUM_OUT_PTR + (<usize>b << 2));
    // Suavizado temporal asimétrico (ataque rápido, caída suave)
    const smoothed: f32 = target > prev ? prev + (target - prev) * 0.55 : prev * 0.84 + target * 0.16;
    store<f32>(SPECTRUM_OUT_PTR + (<usize>b << 2), smoothed);
  }
}

export function getInitSegmentPtr(): usize { return INIT_OUT_PTR; }
export function getInitSegmentLen(): i32 { return load<i32>(PARAM_OUT_PTR + OUT_INIT_LEN); }
export function getMediaSegmentPtr(): usize { return MEDIA_OUT_PTR; }
export function getMediaSegmentLen(): i32 { return load<i32>(PARAM_OUT_PTR + OUT_MEDIA_LEN); }
