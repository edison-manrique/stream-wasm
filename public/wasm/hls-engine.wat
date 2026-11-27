(module
 (type $0 (func (result i32)))
 (type $1 (func))
 (type $2 (func (param i32 i32)))
 (type $3 (func (param i32)))
 (type $4 (func (param i32) (result i32)))
 (type $5 (func (param i32 i32 i32 i64)))
 (type $6 (func (param i32 i32 i32) (result i32)))
 (type $7 (func (param i32 i32) (result i32)))
 (type $8 (func (param i32 f64) (result f64)))
 (global $assembly/arena/Arena.current (mut i32) (i32.const 0))
 (global $assembly/bitstream/brPtr (mut i32) (i32.const 0))
 (global $assembly/bitstream/brLen (mut i32) (i32.const 0))
 (global $assembly/bitstream/brByteOff (mut i32) (i32.const 0))
 (global $assembly/bitstream/brBitOff (mut i32) (i32.const 0))
 (global $assembly/bitstream/SpsMetadata.profile (mut i32) (i32.const 66))
 (global $assembly/bitstream/SpsMetadata.compat (mut i32) (i32.const 224))
 (global $assembly/bitstream/SpsMetadata.level (mut i32) (i32.const 30))
 (global $assembly/bitstream/SpsMetadata.width (mut i32) (i32.const 1280))
 (global $assembly/bitstream/SpsMetadata.height (mut i32) (i32.const 720))
 (global $assembly/ts_demux/DemuxState.pmtPid (mut i32) (i32.const -1))
 (global $assembly/ts_demux/DemuxState.videoPid (mut i32) (i32.const -1))
 (global $assembly/ts_demux/DemuxState.audioPid (mut i32) (i32.const -1))
 (global $assembly/ts_demux/DemuxState.videoPesLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.audioPesLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.spsLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.ppsLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.audioProfile (mut i32) (i32.const 2))
 (global $assembly/ts_demux/DemuxState.audioFreqIdx (mut i32) (i32.const 3))
 (global $assembly/ts_demux/DemuxState.audioChannels (mut i32) (i32.const 2))
 (global $assembly/ts_demux/DemuxState.audioSampleRate (mut i32) (i32.const 48000))
 (global $assembly/ts_demux/DemuxState.hasAudioConfig (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.initDirty (mut i32) (i32.const 1))
 (global $assembly/ts_demux/DemuxState.processedPackets (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.keyframeCount (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.lastPts90k (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.lastVideoPts90k (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.lastVideoDts90k (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.hasVideoDts (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.lastVideoDur (mut i32) (i32.const 3000))
 (global $assembly/ts_demux/DemuxState.expectedAudioPts90k (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.videoSampleCount (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.audioSampleCount (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.videoMdatLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.audioMdatLen (mut i32) (i32.const 0))
 (global $assembly/fmp4_mux/MuxState.seqNumber (mut i32) (i32.const 1))
 (global $assembly/fmp4_mux/MuxState.initLen (mut i32) (i32.const 0))
 (global $assembly/fmp4_mux/MuxState.mediaLen (mut i32) (i32.const 0))
 (global $assembly/fmp4_mux/MuxState.initBuilt (mut i32) (i32.const 0))
 (global $assembly/fmp4_mux/MuxState.initHasVideo (mut i32) (i32.const 0))
 (global $assembly/fmp4_mux/MuxState.initHasAudio (mut i32) (i32.const 0))
 (memory $0 792 792)
 (export "getParamInPtr" (func $assembly/index/getParamInPtr))
 (export "getParamOutPtr" (func $assembly/index/getParamOutPtr))
 (export "getInputPtr" (func $assembly/index/getInputPtr))
 (export "getMaxInputSize" (func $assembly/index/getMaxInputSize))
 (export "getSpectrumOutPtr" (func $assembly/index/getSpectrumOutPtr))
 (export "resetState" (func $assembly/index/resetState))
 (export "secure_wipe" (func $assembly/index/secure_wipe))
 (export "crc32" (func $assembly/index/crc32))
 (export "computeThroughputKbps" (func $assembly/index/computeThroughputKbps))
 (export "runRemuxFromParams" (func $assembly/index/runRemuxFromParams))
 (export "remuxTsSegment" (func $assembly/index/remuxTsSegment))
 (export "remuxAacSegment" (func $assembly/index/remuxAacSegment))
 (export "computeSpectrumBars" (func $assembly/index/computeSpectrumBars))
 (export "getInitSegmentPtr" (func $assembly/index/getInitSegmentPtr))
 (export "getInitSegmentLen" (func $assembly/index/getInitSegmentLen))
 (export "getMediaSegmentPtr" (func $assembly/index/getMediaSegmentPtr))
 (export "getMediaSegmentLen" (func $assembly/index/getMediaSegmentLen))
 (export "memory" (memory $0))
 (start $~start)
 (func $assembly/bitstream/brReadUE (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  loop $while-continue|0
   local.get $2
   i32.const 31
   i32.lt_s
   local.set $5
   global.get $assembly/bitstream/brByteOff
   global.get $assembly/bitstream/brLen
   i32.lt_s
   if (result i32)
    i32.const 0
    local.set $0
    i32.const 0
    local.set $3
    loop $for-loop|0
     local.get $3
     i32.const 0
     i32.le_s
     if
      local.get $0
      i32.const 1
      i32.shl
      local.set $0
      global.get $assembly/bitstream/brByteOff
      global.get $assembly/bitstream/brLen
      i32.lt_s
      if
       local.get $0
       global.get $assembly/bitstream/brPtr
       global.get $assembly/bitstream/brByteOff
       i32.add
       i32.load8_u
       i32.const 7
       global.get $assembly/bitstream/brBitOff
       i32.sub
       i32.shr_s
       i32.const 1
       i32.and
       i32.or
       local.set $0
      end
      global.get $assembly/bitstream/brBitOff
      i32.const 1
      i32.add
      global.set $assembly/bitstream/brBitOff
      global.get $assembly/bitstream/brBitOff
      i32.const 8
      i32.eq
      if
       i32.const 0
       global.set $assembly/bitstream/brBitOff
       global.get $assembly/bitstream/brByteOff
       i32.const 1
       i32.add
       global.set $assembly/bitstream/brByteOff
      end
      local.get $3
      i32.const 1
      i32.add
      local.set $3
      br $for-loop|0
     end
    end
    local.get $0
    i32.eqz
   else
    i32.const 0
   end
   local.get $5
   i32.and
   if
    local.get $2
    i32.const 1
    i32.add
    local.set $2
    br $while-continue|0
   end
  end
  local.get $2
  i32.eqz
  if
   i32.const 0
   return
  end
  loop $for-loop|00
   local.get $2
   local.get $4
   i32.gt_s
   if
    local.get $1
    i32.const 1
    i32.shl
    local.set $1
    global.get $assembly/bitstream/brByteOff
    global.get $assembly/bitstream/brLen
    i32.lt_s
    if
     local.get $1
     global.get $assembly/bitstream/brPtr
     global.get $assembly/bitstream/brByteOff
     i32.add
     i32.load8_u
     i32.const 7
     global.get $assembly/bitstream/brBitOff
     i32.sub
     i32.shr_s
     i32.const 1
     i32.and
     i32.or
     local.set $1
    end
    global.get $assembly/bitstream/brBitOff
    i32.const 1
    i32.add
    global.set $assembly/bitstream/brBitOff
    global.get $assembly/bitstream/brBitOff
    i32.const 8
    i32.eq
    if
     i32.const 0
     global.set $assembly/bitstream/brBitOff
     global.get $assembly/bitstream/brByteOff
     i32.const 1
     i32.add
     global.set $assembly/bitstream/brByteOff
    end
    local.get $4
    i32.const 1
    i32.add
    local.set $4
    br $for-loop|00
   end
  end
  i32.const 1
  local.get $2
  i32.shl
  i32.const 1
  i32.sub
  local.get $1
  i32.add
 )
 (func $assembly/bitstream/brReadSE (result i32)
  (local $0 i32)
  call $assembly/bitstream/brReadUE
  local.tee $0
  i32.const 1
  i32.add
  i32.const 1
  i32.shr_u
  i32.const 1
  i32.const -1
  local.get $0
  i32.const 1
  i32.and
  select
  i32.mul
 )
 (func $assembly/index/runRemuxFromParams (result i32)
  (local $0 i32)
  (local $1 i64)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  i32.const 1028
  i32.load
  i32.const 1024
  i32.load
  local.tee $2
  i32.const 0
  i32.le_s
  local.get $2
  i32.const 16777216
  i32.gt_s
  i32.or
  if
   i32.const 2048
   i32.const 0
   i32.store
   i32.const 0
   return
  end
  i32.const 1
  i32.eq
  if
   local.get $2
   call $assembly/ts_demux/demuxRawAacBuffer
  else
   local.get $2
   call $assembly/ts_demux/demuxTsBuffer
  end
  global.get $assembly/ts_demux/DemuxState.spsLen
  i32.const 0
  i32.gt_s
  local.tee $0
  if
   global.get $assembly/ts_demux/DemuxState.ppsLen
   i32.const 0
   i32.gt_s
   local.set $0
  end
  global.get $assembly/ts_demux/DemuxState.videoSampleCount
  i32.const 0
  i32.gt_s
  local.tee $2
  i32.eqz
  if
   local.get $2
   local.set $0
  end
  global.get $assembly/ts_demux/DemuxState.audioSampleCount
  i32.const 0
  i32.gt_s
  local.set $4
  global.get $assembly/fmp4_mux/MuxState.initBuilt
  if
   i32.const 1
   local.get $4
   local.get $0
   select
   i32.const 0
   i32.const 1
   global.get $assembly/fmp4_mux/MuxState.initHasVideo
   global.get $assembly/fmp4_mux/MuxState.initHasVideo
   local.get $0
   global.get $assembly/fmp4_mux/MuxState.initHasVideo
   select
   local.tee $2
   i32.const 0
   i32.ne
   i32.ne
   local.tee $3
   global.get $assembly/fmp4_mux/MuxState.initHasAudio
   local.get $4
   global.get $assembly/fmp4_mux/MuxState.initHasAudio
   select
   local.tee $5
   global.get $assembly/fmp4_mux/MuxState.initHasAudio
   i32.ne
   local.get $3
   select
   global.get $assembly/ts_demux/DemuxState.initDirty
   select
   select
   if (result i32)
    local.get $2
    local.get $5
    call $assembly/fmp4_mux/buildInitSegmentZeroAlloc
    i32.const 1
   else
    i32.const 0
   end
   local.set $3
   global.get $assembly/fmp4_mux/MuxState.initHasVideo
   global.get $assembly/fmp4_mux/MuxState.initHasAudio
   call $assembly/fmp4_mux/buildMediaSegmentZeroAlloc
  else
   i32.const 1
   local.get $4
   local.get $0
   select
   if
    local.get $0
    local.get $4
    call $assembly/fmp4_mux/buildInitSegmentZeroAlloc
    i32.const 1
    local.set $3
    global.get $assembly/fmp4_mux/MuxState.initHasVideo
    global.get $assembly/fmp4_mux/MuxState.initHasAudio
    call $assembly/fmp4_mux/buildMediaSegmentZeroAlloc
   else
    i32.const 0
    global.set $assembly/fmp4_mux/MuxState.mediaLen
   end
  end
  global.get $assembly/fmp4_mux/MuxState.mediaLen
  i32.const 0
  i32.gt_s
  local.set $2
  global.get $assembly/bitstream/SpsMetadata.level
  global.get $assembly/bitstream/SpsMetadata.profile
  i32.const 16
  i32.shl
  global.get $assembly/bitstream/SpsMetadata.compat
  i32.const 8
  i32.shl
  i32.or
  i32.or
  local.set $5
  global.get $assembly/ts_demux/DemuxState.videoPid
  i32.const -1
  global.get $assembly/fmp4_mux/MuxState.initHasVideo
  select
  local.set $6
  global.get $assembly/ts_demux/DemuxState.audioPid
  i32.const -1
  global.get $assembly/fmp4_mux/MuxState.initHasAudio
  select
  local.set $7
  global.get $assembly/ts_demux/DemuxState.lastPts90k
  local.set $1
  local.get $0
  if (result i64)
   i32.const 21287424
   i64.load
  else
   local.get $4
   if (result i64)
    i32.const 21330432
    i64.load
   else
    local.get $1
   end
  end
  local.set $1
  i32.const 2048
  local.get $2
  i32.store
  i32.const 2052
  global.get $assembly/fmp4_mux/MuxState.initLen
  i32.const 0
  local.get $3
  select
  i32.store
  i32.const 2056
  global.get $assembly/fmp4_mux/MuxState.mediaLen
  i32.store
  i32.const 2060
  local.get $6
  i32.store
  i32.const 2064
  local.get $7
  i32.store
  i32.const 2068
  global.get $assembly/bitstream/SpsMetadata.width
  i32.const 0
  global.get $assembly/fmp4_mux/MuxState.initHasVideo
  select
  i32.store
  i32.const 2072
  global.get $assembly/bitstream/SpsMetadata.height
  i32.const 0
  global.get $assembly/fmp4_mux/MuxState.initHasVideo
  select
  i32.store
  i32.const 2076
  global.get $assembly/ts_demux/DemuxState.audioSampleRate
  i32.store
  i32.const 2080
  global.get $assembly/ts_demux/DemuxState.audioChannels
  i32.store
  i32.const 2084
  global.get $assembly/ts_demux/DemuxState.processedPackets
  i32.store
  i32.const 2088
  global.get $assembly/ts_demux/DemuxState.keyframeCount
  i32.store
  i32.const 2092
  local.get $5
  i32.store
  i32.const 2096
  global.get $assembly/ts_demux/DemuxState.audioProfile
  i32.store
  i32.const 2104
  global.get $assembly/ts_demux/DemuxState.lastPts90k
  f64.convert_i64_u
  f64.const 90
  f64.div
  f64.store
  i32.const 2112
  local.get $1
  f64.convert_i64_u
  f64.const 90
  f64.div
  f64.store
  local.get $2
 )
 (func $assembly/ts_demux/scanAdtsFrames (param $0 i32) (param $1 i32) (param $2 i32) (param $3 i64)
  (local $4 i32)
  (local $5 i32)
  (local $6 i64)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  (local $11 i64)
  loop $while-continue|0
   global.get $assembly/ts_demux/DemuxState.audioSampleCount
   i32.const 4096
   i32.lt_s
   local.get $1
   i32.const 7
   i32.add
   local.get $2
   i32.le_s
   i32.and
   if
    block $while-break|0
     local.get $0
     local.get $1
     i32.add
     i32.load8_u
     i32.const 255
     i32.eq
     if (result i32)
      local.get $0
      local.get $1
      i32.const 1
      i32.add
      i32.add
      i32.load8_u
      i32.const 246
      i32.and
      i32.const 240
      i32.eq
     else
      i32.const 0
     end
     if (result i32)
      local.get $0
      local.get $1
      i32.const 2
      i32.add
      i32.add
      i32.load8_u
      local.tee $8
      i32.const 6
      i32.shr_u
      i32.const 1
      i32.add
      local.set $9
      local.get $8
      i32.const 1
      i32.and
      i32.const 2
      i32.shl
      local.get $0
      local.get $1
      i32.const 3
      i32.add
      i32.add
      i32.load8_u
      local.tee $4
      i32.const 6
      i32.shr_u
      i32.or
      local.set $10
      local.get $4
      i32.const 3
      i32.and
      i32.const 11
      i32.shl
      local.get $0
      local.get $1
      i32.const 4
      i32.add
      i32.add
      i32.load8_u
      i32.const 3
      i32.shl
      i32.or
      local.get $0
      local.get $1
      i32.const 5
      i32.add
      i32.add
      i32.load8_u
      i32.const 5
      i32.shr_u
      i32.or
      local.tee $5
      i32.const 7
      i32.const 9
      local.get $1
      i32.const 1
      i32.add
      local.tee $4
      local.get $0
      i32.add
      i32.load8_u
      i32.const 1
      i32.and
      select
      local.tee $7
      i32.le_s
      local.get $8
      i32.const 2
      i32.shr_u
      i32.const 15
      i32.and
      local.tee $8
      i32.const 12
      i32.gt_u
      i32.or
      if
       local.get $4
       local.set $1
       br $while-continue|0
      end
      local.get $1
      local.get $5
      i32.add
      local.get $2
      i32.gt_s
      br_if $while-break|0
      global.get $assembly/ts_demux/DemuxState.hasAudioConfig
      i32.eqz
      global.get $assembly/ts_demux/DemuxState.audioFreqIdx
      local.get $8
      i32.ne
      i32.or
      local.get $10
      i32.const 2
      local.get $10
      select
      local.tee $4
      global.get $assembly/ts_demux/DemuxState.audioChannels
      i32.ne
      i32.or
      global.get $assembly/ts_demux/DemuxState.audioProfile
      local.get $9
      i32.ne
      i32.or
      if
       local.get $9
       global.set $assembly/ts_demux/DemuxState.audioProfile
       local.get $8
       global.set $assembly/ts_demux/DemuxState.audioFreqIdx
       local.get $4
       global.set $assembly/ts_demux/DemuxState.audioChannels
       block $assembly/ts_demux/getSampleRateByIdx|inlined.0 (result i32)
        i32.const 96000
        local.get $8
        i32.eqz
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 88200
        local.get $8
        i32.const 1
        i32.eq
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 64000
        local.get $8
        i32.const 2
        i32.eq
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 48000
        local.get $8
        i32.const 3
        i32.eq
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 44100
        local.get $8
        i32.const 4
        i32.eq
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 32000
        local.get $8
        i32.const 5
        i32.eq
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 24000
        local.get $8
        i32.const 6
        i32.eq
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 22050
        local.get $8
        i32.const 7
        i32.eq
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 16000
        local.get $8
        i32.const 8
        i32.eq
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 12000
        local.get $8
        i32.const 9
        i32.eq
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 11025
        local.get $8
        i32.const 10
        i32.eq
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 8000
        local.get $8
        i32.const 11
        i32.eq
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 7350
        local.get $8
        i32.const 12
        i32.eq
        br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
        drop
        i32.const 48000
       end
       global.set $assembly/ts_demux/DemuxState.audioSampleRate
       i32.const 1
       global.set $assembly/ts_demux/DemuxState.hasAudioConfig
       i32.const 1
       global.set $assembly/ts_demux/DemuxState.initDirty
      end
      local.get $5
      local.get $7
      i32.sub
      local.tee $4
      global.get $assembly/ts_demux/DemuxState.audioMdatLen
      i32.add
      i32.const 1048576
      i32.gt_s
      br_if $while-break|0
      global.get $assembly/ts_demux/DemuxState.audioMdatLen
      local.tee $8
      i32.const 33995520
      i32.add
      local.get $0
      local.get $1
      local.get $7
      i32.add
      i32.add
      local.get $4
      memory.copy
      global.get $assembly/ts_demux/DemuxState.audioMdatLen
      local.get $4
      i32.add
      global.set $assembly/ts_demux/DemuxState.audioMdatLen
      global.get $assembly/ts_demux/DemuxState.audioSampleCount
      local.tee $7
      i32.const 3
      i32.shl
      i32.const 21330432
      i32.add
      local.get $3
      local.get $6
      i64.const 92160000
      i64.mul
      global.get $assembly/ts_demux/DemuxState.audioSampleRate
      i64.extend_i32_s
      local.tee $11
      i64.div_u
      i64.add
      i64.store
      local.get $7
      i32.const 2
      i32.shl
      local.tee $9
      i32.const 21363200
      i32.add
      local.get $8
      i32.store
      local.get $9
      i32.const 21379584
      i32.add
      local.get $4
      i32.store
      local.get $9
      i32.const 21395968
      i32.add
      i32.const 1024
      i32.store
      local.get $7
      i32.const 1
      i32.add
      global.set $assembly/ts_demux/DemuxState.audioSampleCount
      local.get $3
      local.get $6
      i64.const 1
      i64.add
      local.tee $6
      i64.const 92160000
      i64.mul
      local.get $11
      i64.div_u
      i64.add
      local.tee $11
      global.set $assembly/ts_demux/DemuxState.expectedAudioPts90k
      local.get $11
      global.set $assembly/ts_demux/DemuxState.lastPts90k
      local.get $1
      local.get $5
      i32.add
     else
      local.get $1
      i32.const 1
      i32.add
     end
     local.set $1
     br $while-continue|0
    end
   end
  end
 )
 (func $assembly/ts_demux/handleNalUnit (param $0 i32) (param $1 i32) (param $2 i32) (result i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  local.get $1
  i32.const 0
  i32.le_s
  if
   local.get $2
   return
  end
  local.get $0
  i32.load8_u
  i32.const 31
  i32.and
  local.tee $4
  i32.const 7
  i32.eq
  if
   loop $while-continue|0
    local.get $1
    i32.const 1
    i32.gt_s
    if (result i32)
     local.get $0
     local.get $1
     i32.const 1
     i32.sub
     i32.add
     i32.load8_u
    else
     i32.const 1
    end
    i32.eqz
    if
     local.get $1
     i32.const 1
     i32.sub
     local.set $1
     br $while-continue|0
    end
   end
   block $__inlined_func$assembly/ts_demux/memBytesEqual$23 (result i32)
    i32.const 0
    i32.const 256
    local.get $1
    local.get $1
    i32.const 256
    i32.ge_s
    select
    local.tee $3
    global.get $assembly/ts_demux/DemuxState.spsLen
    local.tee $4
    i32.ne
    br_if $__inlined_func$assembly/ts_demux/memBytesEqual$23
    drop
    i32.const 0
    local.set $1
    loop $for-loop|0
     local.get $1
     local.get $4
     i32.lt_s
     if
      i32.const 0
      local.get $1
      i32.const 21270528
      i32.add
      i32.load8_u
      local.get $0
      local.get $1
      i32.add
      i32.load8_u
      i32.ne
      br_if $__inlined_func$assembly/ts_demux/memBytesEqual$23
      drop
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|0
     end
    end
    i32.const 1
   end
   i32.eqz
   if
    i32.const 21270528
    local.get $0
    local.get $3
    memory.copy
    local.get $3
    global.set $assembly/ts_demux/DemuxState.spsLen
    local.get $3
    call $assembly/bitstream/parseSpsZeroAlloc
    i32.const 1
    global.set $assembly/ts_demux/DemuxState.initDirty
   end
   local.get $2
   return
  end
  local.get $4
  i32.const 8
  i32.eq
  if
   loop $while-continue|01
    local.get $1
    i32.const 1
    i32.gt_s
    if (result i32)
     local.get $0
     local.get $1
     i32.const 1
     i32.sub
     i32.add
     i32.load8_u
    else
     i32.const 1
    end
    i32.eqz
    if
     local.get $1
     i32.const 1
     i32.sub
     local.set $1
     br $while-continue|01
    end
   end
   block $__inlined_func$assembly/ts_demux/memBytesEqual$25 (result i32)
    i32.const 0
    i32.const 256
    local.get $1
    local.get $1
    i32.const 256
    i32.ge_s
    select
    local.tee $3
    global.get $assembly/ts_demux/DemuxState.ppsLen
    local.tee $4
    i32.ne
    br_if $__inlined_func$assembly/ts_demux/memBytesEqual$25
    drop
    i32.const 0
    local.set $1
    loop $for-loop|02
     local.get $1
     local.get $4
     i32.lt_s
     if
      i32.const 0
      local.get $1
      i32.const 21270784
      i32.add
      i32.load8_u
      local.get $0
      local.get $1
      i32.add
      i32.load8_u
      i32.ne
      br_if $__inlined_func$assembly/ts_demux/memBytesEqual$25
      drop
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|02
     end
    end
    i32.const 1
   end
   i32.eqz
   if
    i32.const 21270784
    local.get $0
    local.get $3
    memory.copy
    local.get $3
    global.set $assembly/ts_demux/DemuxState.ppsLen
    i32.const 1
    global.set $assembly/ts_demux/DemuxState.initDirty
   end
   local.get $2
   return
  end
  local.get $4
  i32.const 9
  i32.eq
  if
   local.get $2
   return
  end
  global.get $assembly/ts_demux/DemuxState.videoMdatLen
  i32.const 4
  i32.add
  local.get $1
  i32.add
  i32.const 12582912
  i32.gt_s
  if
   local.get $2
   return
  end
  global.get $assembly/ts_demux/DemuxState.videoMdatLen
  local.tee $3
  i32.const 21412608
  i32.add
  local.tee $5
  local.get $1
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $5
  local.get $1
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $5
  local.get $1
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $5
  local.get $1
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  global.set $assembly/ts_demux/DemuxState.videoMdatLen
  global.get $assembly/ts_demux/DemuxState.videoMdatLen
  i32.const 21412608
  i32.add
  local.get $0
  local.get $1
  memory.copy
  global.get $assembly/ts_demux/DemuxState.videoMdatLen
  local.get $1
  i32.add
  global.set $assembly/ts_demux/DemuxState.videoMdatLen
  local.get $2
  i32.const 1
  i32.or
  local.get $2
  local.get $4
  i32.const 5
  i32.eq
  select
 )
 (func $assembly/ts_demux/flushVideoPes
  (local $0 i32)
  (local $1 i64)
  (local $2 i32)
  (local $3 i32)
  (local $4 i64)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  block $folding-inner0
   global.get $assembly/ts_demux/DemuxState.videoPesLen
   local.tee $6
   i32.const 9
   i32.lt_s
   br_if $folding-inner0
   i32.const 16814080
   i32.load8_u
   if (result i32)
    i32.const 1
   else
    i32.const 16814081
    i32.load8_u
   end
   if (result i32)
    i32.const 1
   else
    i32.const 16814082
    i32.load8_u
    i32.const 1
    i32.ne
   end
   br_if $folding-inner0
   i32.const 16814087
   i32.load8_u
   local.set $3
   local.get $6
   i32.const 16814088
   i32.load8_u
   i32.const 9
   i32.add
   local.tee $2
   i32.le_s
   global.get $assembly/ts_demux/DemuxState.videoSampleCount
   i32.const 2048
   i32.ge_s
   i32.or
   br_if $folding-inner0
   global.get $assembly/ts_demux/DemuxState.lastVideoDts90k
   global.get $assembly/ts_demux/DemuxState.lastVideoDur
   i64.extend_i32_u
   i64.add
   global.get $assembly/ts_demux/DemuxState.lastVideoPts90k
   local.tee $4
   global.get $assembly/ts_demux/DemuxState.hasVideoDts
   select
   local.set $1
   local.get $6
   i32.const 14
   i32.ge_s
   i32.const 0
   local.get $3
   i32.const 128
   i32.and
   select
   if
    i32.const 16814089
    i64.load8_u
    i64.const 14
    i64.and
    i64.const 29
    i64.shl
    i32.const 16814090
    i64.load8_u
    i64.const 22
    i64.shl
    i64.or
    i32.const 16814091
    i64.load8_u
    i64.const 254
    i64.and
    i64.const 14
    i64.shl
    i64.or
    i32.const 16814092
    i64.load8_u
    i64.const 7
    i64.shl
    i64.or
    i32.const 16814093
    i64.load8_u
    i64.const 254
    i64.and
    i64.const 1
    i64.shr_u
    i64.or
    local.tee $4
    local.set $1
    local.get $6
    i32.const 19
    i32.ge_s
    i32.const 0
    local.get $3
    i32.const 64
    i32.and
    select
    if
     i32.const 16814094
     i64.load8_u
     i64.const 14
     i64.and
     i64.const 29
     i64.shl
     i32.const 16814095
     i64.load8_u
     i64.const 22
     i64.shl
     i64.or
     i32.const 16814096
     i64.load8_u
     i64.const 254
     i64.and
     i64.const 14
     i64.shl
     i64.or
     i32.const 16814097
     i64.load8_u
     i64.const 7
     i64.shl
     i64.or
     i32.const 16814098
     i64.load8_u
     i64.const 254
     i64.and
     i64.const 1
     i64.shr_u
     i64.or
     local.set $1
    end
    local.get $4
    global.set $assembly/ts_demux/DemuxState.lastVideoPts90k
    local.get $4
    global.set $assembly/ts_demux/DemuxState.lastPts90k
   end
   global.get $assembly/ts_demux/DemuxState.lastVideoDts90k
   local.get $1
   local.get $1
   global.get $assembly/ts_demux/DemuxState.lastVideoDts90k
   i64.lt_u
   i32.const 0
   global.get $assembly/ts_demux/DemuxState.hasVideoDts
   select
   i32.const 0
   global.get $assembly/ts_demux/DemuxState.lastVideoDts90k
   local.get $1
   i64.sub
   i64.const 900000
   i64.lt_u
   select
   select
   local.tee $1
   global.set $assembly/ts_demux/DemuxState.lastVideoDts90k
   i32.const 1
   global.set $assembly/ts_demux/DemuxState.hasVideoDts
   global.get $assembly/ts_demux/DemuxState.videoMdatLen
   local.set $5
   i32.const -1
   local.set $3
   loop $while-continue|0
    local.get $2
    i32.const 2
    i32.add
    local.get $6
    i32.lt_s
    if
     local.get $2
     i32.const 16814082
     i32.add
     i32.load8_u
     local.tee $7
     i32.const 1
     i32.gt_u
     if
      local.get $2
      i32.const 3
      i32.add
      local.set $2
      br $while-continue|0
     end
     local.get $7
     if (result i32)
      i32.const 0
      i32.const 3
      local.get $2
      i32.const 16814080
      i32.add
      i32.load8_u
      if (result i32)
       i32.const 1
      else
       local.get $2
       i32.const 16814081
       i32.add
       i32.load8_u
      end
      select
     else
      i32.const 4
      i32.const 0
      local.get $2
      i32.const 3
      i32.add
      local.get $6
      i32.lt_s
      if (result i32)
       local.get $2
       i32.const 16814080
       i32.add
       i32.load8_u
      else
       i32.const 1
      end
      if (result i32)
       i32.const 1
      else
       local.get $2
       i32.const 16814081
       i32.add
       i32.load8_u
      end
      if (result i32)
       i32.const 0
      else
       local.get $2
       i32.const 16814083
       i32.add
       i32.load8_u
       i32.const 1
       i32.eq
      end
      select
     end
     local.tee $7
     if
      local.get $2
      local.get $3
      i32.gt_s
      local.get $3
      i32.const 0
      i32.ge_s
      i32.and
      if
       local.get $3
       i32.const 16814080
       i32.add
       local.get $2
       local.get $3
       i32.sub
       local.get $0
       call $assembly/ts_demux/handleNalUnit
       local.set $0
      end
      local.get $2
      local.get $7
      i32.add
      local.tee $2
      local.set $3
     else
      local.get $2
      i32.const 1
      i32.add
      local.set $2
     end
     br $while-continue|0
    end
   end
   local.get $3
   local.get $6
   i32.lt_s
   local.get $3
   i32.const 0
   i32.ge_s
   i32.and
   if
    local.get $3
    i32.const 16814080
    i32.add
    local.get $6
    local.get $3
    i32.sub
    local.get $0
    call $assembly/ts_demux/handleNalUnit
    local.set $0
   end
   global.get $assembly/ts_demux/DemuxState.ppsLen
   i32.eqz
   global.get $assembly/ts_demux/DemuxState.spsLen
   i32.eqz
   i32.or
   if
    local.get $5
    global.set $assembly/ts_demux/DemuxState.videoMdatLen
    br $folding-inner0
   end
   global.get $assembly/ts_demux/DemuxState.videoMdatLen
   local.get $5
   i32.sub
   local.tee $2
   i32.const 0
   i32.gt_s
   if
    global.get $assembly/ts_demux/DemuxState.videoSampleCount
    local.tee $3
    i32.const 3
    i32.shl
    local.tee $6
    i32.const 21271040
    i32.add
    local.get $4
    i64.store
    local.get $6
    i32.const 21287424
    i32.add
    local.get $1
    i64.store
    local.get $3
    i32.const 2
    i32.shl
    local.tee $6
    i32.const 21303808
    i32.add
    local.get $5
    i32.store
    local.get $6
    i32.const 21312000
    i32.add
    local.get $2
    i32.store
    local.get $3
    i32.const 21328384
    i32.add
    local.get $0
    i32.const 1
    i32.and
    local.tee $0
    i32.store8
    local.get $0
    if
     global.get $assembly/ts_demux/DemuxState.keyframeCount
     i32.const 1
     i32.add
     global.set $assembly/ts_demux/DemuxState.keyframeCount
    end
    local.get $3
    i32.const 1
    i32.add
    global.set $assembly/ts_demux/DemuxState.videoSampleCount
   end
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.videoPesLen
   return
  end
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoPesLen
 )
 (func $assembly/ts_demux/flushAudioPes
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i64)
  global.get $assembly/ts_demux/DemuxState.audioPesLen
  local.tee $0
  i32.const 9
  i32.lt_s
  if
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.audioPesLen
   return
  end
  i32.const 21008384
  i32.load8_u
  if (result i32)
   i32.const 1
  else
   i32.const 21008385
   i32.load8_u
  end
  if (result i32)
   i32.const 1
  else
   i32.const 21008386
   i32.load8_u
   i32.const 1
   i32.ne
  end
  if
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.audioPesLen
   return
  end
  i32.const 21008391
  i32.load8_u
  local.set $1
  i32.const 21008392
  i32.load8_u
  i32.const 9
  i32.add
  local.tee $2
  local.get $0
  i32.ge_s
  if
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.audioPesLen
   return
  end
  global.get $assembly/ts_demux/DemuxState.expectedAudioPts90k
  local.set $3
  i32.const 21008384
  local.get $2
  local.get $0
  local.get $0
  i32.const 14
  i32.ge_s
  i32.const 0
  local.get $1
  i32.const 128
  i32.and
  select
  if (result i64)
   i32.const 21008393
   i64.load8_u
   i64.const 14
   i64.and
   i64.const 29
   i64.shl
   i32.const 21008394
   i64.load8_u
   i64.const 22
   i64.shl
   i64.or
   i32.const 21008395
   i64.load8_u
   i64.const 254
   i64.and
   i64.const 14
   i64.shl
   i64.or
   i32.const 21008396
   i64.load8_u
   i64.const 7
   i64.shl
   i64.or
   i32.const 21008397
   i64.load8_u
   i64.const 254
   i64.and
   i64.const 1
   i64.shr_u
   i64.or
  else
   local.get $3
  end
  call $assembly/ts_demux/scanAdtsFrames
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioPesLen
 )
 (func $assembly/fmp4_mux/buildMediaSegmentZeroAlloc (param $0 i32) (param $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i64)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i64)
  (local $11 i32)
  (local $12 i32)
  (local $13 i32)
  global.get $assembly/ts_demux/DemuxState.audioSampleCount
  local.tee $8
  i32.const 0
  i32.gt_s
  local.get $1
  local.get $1
  select
  local.tee $5
  global.get $assembly/ts_demux/DemuxState.videoSampleCount
  local.tee $9
  i32.const 0
  i32.gt_s
  local.get $0
  local.get $0
  select
  local.tee $6
  i32.or
  i32.eqz
  if
   i32.const 0
   global.set $assembly/fmp4_mux/MuxState.mediaLen
   return
  end
  i32.const 0
  local.set $1
  loop $for-loop|0
   local.get $1
   local.get $9
   i32.lt_s
   if
    global.get $assembly/ts_demux/DemuxState.lastVideoDur
    local.set $0
    local.get $1
    i32.const 1
    i32.add
    local.get $9
    i32.lt_s
    if
     local.get $1
     i32.const 3
     i32.shl
     local.tee $0
     i32.const 21287432
     i32.add
     i64.load
     local.tee $4
     local.get $0
     i32.const 21287424
     i32.add
     i64.load
     local.tee $10
     i64.sub
     i32.wrap_i64
     global.get $assembly/ts_demux/DemuxState.lastVideoDur
     local.get $4
     local.get $10
     i64.gt_u
     select
     local.tee $0
     global.get $assembly/ts_demux/DemuxState.lastVideoDur
     local.get $0
     i32.const 90000
     i32.lt_u
     i32.const 0
     local.get $0
     select
     select
     local.tee $0
     global.set $assembly/ts_demux/DemuxState.lastVideoDur
    else
     local.get $1
     i32.const 0
     i32.gt_s
     if
      local.get $1
      i32.const 2
      i32.shl
      i32.const 21320188
      i32.add
      i32.load
      local.set $0
     end
    end
    local.get $1
    i32.const 2
    i32.shl
    i32.const 21320192
    i32.add
    local.get $0
    i32.store
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $for-loop|0
   end
  end
  i32.const 35052288
  i32.const 0
  i32.store8
  i32.const 35052289
  i32.const 0
  i32.store8
  i32.const 35052290
  i32.const 0
  i32.store8
  i32.const 35052291
  i32.const 0
  i32.store8
  i32.const 35052292
  i32.const 109
  i32.store8
  i32.const 35052293
  i32.const 111
  i32.store8
  i32.const 35052294
  i32.const 111
  i32.store8
  i32.const 35052295
  i32.const 102
  i32.store8
  i32.const 35052296
  i32.const 0
  i32.store8
  i32.const 35052297
  i32.const 0
  i32.store8
  i32.const 35052298
  i32.const 0
  i32.store8
  i32.const 35052299
  i32.const 0
  i32.store8
  i32.const 35052300
  i32.const 109
  i32.store8
  i32.const 35052301
  i32.const 102
  i32.store8
  i32.const 35052302
  i32.const 104
  i32.store8
  i32.const 35052303
  i32.const 100
  i32.store8
  i32.const 35052304
  i32.const 0
  i32.store8
  i32.const 35052305
  i32.const 0
  i32.store8
  i32.const 35052306
  i32.const 0
  i32.store8
  i32.const 35052307
  i32.const 0
  i32.store8
  global.get $assembly/fmp4_mux/MuxState.seqNumber
  local.tee $0
  i32.const 1
  i32.add
  global.set $assembly/fmp4_mux/MuxState.seqNumber
  i32.const 35052308
  local.get $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35052309
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35052310
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35052311
  local.get $0
  i32.store8
  i32.const 24
  local.set $0
  i32.const 35052296
  i32.const 0
  i32.store8
  i32.const 35052297
  i32.const 0
  i32.store8
  i32.const 35052298
  i32.const 0
  i32.store8
  i32.const 35052299
  i32.const 16
  i32.store8
  i32.const -1
  local.set $7
  i32.const -1
  local.set $3
  local.get $6
  if
   i32.const 35052312
   i32.const 0
   i32.store8
   i32.const 35052313
   i32.const 0
   i32.store8
   i32.const 35052314
   i32.const 0
   i32.store8
   i32.const 35052315
   i32.const 0
   i32.store8
   i32.const 35052316
   i32.const 116
   i32.store8
   i32.const 35052317
   i32.const 114
   i32.store8
   i32.const 35052318
   i32.const 97
   i32.store8
   i32.const 35052319
   i32.const 102
   i32.store8
   i32.const 35052320
   i32.const 0
   i32.store8
   i32.const 35052321
   i32.const 0
   i32.store8
   i32.const 35052322
   i32.const 0
   i32.store8
   i32.const 35052323
   i32.const 0
   i32.store8
   i32.const 35052324
   i32.const 116
   i32.store8
   i32.const 35052325
   i32.const 102
   i32.store8
   i32.const 35052326
   i32.const 104
   i32.store8
   i32.const 35052327
   i32.const 100
   i32.store8
   i32.const 35052328
   i32.const 0
   i32.store8
   i32.const 35052329
   i32.const 2
   i32.store8
   i32.const 35052330
   i32.const 0
   i32.store8
   i32.const 35052331
   i32.const 0
   i32.store8
   i32.const 35052332
   i32.const 0
   i32.store8
   i32.const 35052333
   i32.const 0
   i32.store8
   i32.const 35052334
   i32.const 0
   i32.store8
   i32.const 35052335
   i32.const 1
   i32.store8
   i32.const 35052320
   i32.const 0
   i32.store8
   i32.const 35052321
   i32.const 0
   i32.store8
   i32.const 35052322
   i32.const 0
   i32.store8
   i32.const 35052323
   i32.const 16
   i32.store8
   i32.const 35052336
   i32.const 0
   i32.store8
   i32.const 35052337
   i32.const 0
   i32.store8
   i32.const 35052338
   i32.const 0
   i32.store8
   i32.const 35052339
   i32.const 0
   i32.store8
   i32.const 35052340
   i32.const 116
   i32.store8
   i32.const 35052341
   i32.const 102
   i32.store8
   i32.const 35052342
   i32.const 100
   i32.store8
   i32.const 35052343
   i32.const 116
   i32.store8
   i32.const 35052344
   i32.const 1
   i32.store8
   i32.const 35052345
   i32.const 0
   i32.store8
   i32.const 35052346
   i32.const 0
   i32.store8
   i32.const 35052347
   i32.const 0
   i32.store8
   i32.const 35052348
   i32.const 21287424
   i64.load
   local.tee $4
   i64.const 32
   i64.shr_u
   i64.const 4294967295
   i64.and
   i32.wrap_i64
   local.tee $0
   i32.const 24
   i32.shr_u
   i32.store8
   i32.const 35052349
   local.get $0
   i32.const 16
   i32.shr_u
   i32.store8
   i32.const 35052350
   local.get $0
   i32.const 8
   i32.shr_u
   i32.store8
   i32.const 35052351
   local.get $0
   i32.store8
   i32.const 35052352
   local.get $4
   i64.const 4294967295
   i64.and
   i32.wrap_i64
   local.tee $0
   i32.const 24
   i32.shr_u
   i32.store8
   i32.const 35052353
   local.get $0
   i32.const 16
   i32.shr_u
   i32.store8
   i32.const 35052354
   local.get $0
   i32.const 8
   i32.shr_u
   i32.store8
   i32.const 35052355
   local.get $0
   i32.store8
   i32.const 35052336
   i32.const 0
   i32.store8
   i32.const 35052337
   i32.const 0
   i32.store8
   i32.const 35052338
   i32.const 0
   i32.store8
   i32.const 35052339
   i32.const 20
   i32.store8
   i32.const 35052356
   i32.const 0
   i32.store8
   i32.const 35052357
   i32.const 0
   i32.store8
   i32.const 35052358
   i32.const 0
   i32.store8
   i32.const 35052359
   i32.const 0
   i32.store8
   i32.const 35052360
   i32.const 116
   i32.store8
   i32.const 35052361
   i32.const 114
   i32.store8
   i32.const 35052362
   i32.const 117
   i32.store8
   i32.const 35052363
   i32.const 110
   i32.store8
   i32.const 35052364
   i32.const 0
   i32.store8
   i32.const 35052365
   i32.const 0
   i32.store8
   i32.const 35052366
   i32.const 15
   i32.store8
   i32.const 35052367
   i32.const 1
   i32.store8
   i32.const 35052368
   local.get $9
   i32.const 24
   i32.shr_u
   i32.store8
   i32.const 35052369
   local.get $9
   i32.const 16
   i32.shr_u
   i32.store8
   i32.const 35052370
   local.get $9
   i32.const 8
   i32.shr_u
   i32.store8
   i32.const 35052371
   local.get $9
   i32.store8
   i32.const 84
   local.set $7
   i32.const 35052372
   i32.const 0
   i32.store8
   i32.const 35052373
   i32.const 0
   i32.store8
   i32.const 35052374
   i32.const 0
   i32.store8
   i32.const 35052375
   i32.const 0
   i32.store8
   i32.const 88
   local.set $0
   loop $for-loop|1
    local.get $2
    local.get $9
    i32.lt_s
    if
     local.get $2
     i32.const 2
     i32.shl
     local.tee $1
     i32.const 21312000
     i32.add
     i32.load
     local.set $11
     local.get $2
     i32.const 21328384
     i32.add
     i32.load8_u
     i32.const 0
     i32.ne
     local.set $12
     local.get $2
     i32.const 3
     i32.shl
     local.tee $13
     i32.const 21271040
     i32.add
     i64.load
     local.tee $4
     local.get $13
     i32.const 21287424
     i32.add
     i64.load
     local.tee $10
     i64.sub
     i64.const 0
     local.get $4
     local.get $10
     i64.ge_u
     select
     local.set $4
     local.get $0
     i32.const 35052288
     i32.add
     local.tee $13
     local.get $1
     i32.const 21320192
     i32.add
     i32.load
     local.tee $1
     i32.const 24
     i32.shr_u
     i32.store8
     local.get $13
     local.get $1
     i32.const 16
     i32.shr_u
     i32.store8 offset=1
     local.get $13
     local.get $1
     i32.const 8
     i32.shr_u
     i32.store8 offset=2
     local.get $13
     local.get $1
     i32.store8 offset=3
     local.get $0
     i32.const 4
     i32.add
     local.tee $0
     i32.const 35052288
     i32.add
     local.tee $1
     local.get $11
     i32.const 24
     i32.shr_u
     i32.store8
     local.get $1
     local.get $11
     i32.const 16
     i32.shr_u
     i32.store8 offset=1
     local.get $1
     local.get $11
     i32.const 8
     i32.shr_u
     i32.store8 offset=2
     local.get $1
     local.get $11
     i32.store8 offset=3
     local.get $0
     i32.const 4
     i32.add
     local.tee $0
     i32.const 35052288
     i32.add
     local.tee $1
     i32.const 33554432
     i32.const 16842752
     local.get $12
     select
     local.tee $11
     i32.const 24
     i32.shr_u
     i32.store8
     local.get $1
     local.get $11
     i32.const 16
     i32.shr_u
     i32.store8 offset=1
     local.get $1
     local.get $11
     i32.const 8
     i32.shr_u
     i32.store8 offset=2
     local.get $1
     local.get $11
     i32.store8 offset=3
     local.get $0
     i32.const 4
     i32.add
     local.tee $0
     i32.const 35052288
     i32.add
     local.tee $1
     local.get $4
     i32.wrap_i64
     i32.const 0
     local.get $4
     i64.const 900000
     i64.lt_u
     select
     local.tee $11
     i32.const 24
     i32.shr_u
     i32.store8
     local.get $1
     local.get $11
     i32.const 16
     i32.shr_u
     i32.store8 offset=1
     local.get $1
     local.get $11
     i32.const 8
     i32.shr_u
     i32.store8 offset=2
     local.get $1
     local.get $11
     i32.store8 offset=3
     local.get $0
     i32.const 4
     i32.add
     local.set $0
     local.get $2
     i32.const 1
     i32.add
     local.set $2
     br $for-loop|1
    end
   end
   i32.const 35052356
   local.get $0
   i32.const 68
   i32.sub
   local.tee $1
   i32.const 24
   i32.shr_u
   i32.store8
   i32.const 35052357
   local.get $1
   i32.const 16
   i32.shr_u
   i32.store8
   i32.const 35052358
   local.get $1
   i32.const 8
   i32.shr_u
   i32.store8
   i32.const 35052359
   local.get $1
   i32.store8
   i32.const 35052312
   local.get $0
   i32.const 24
   i32.sub
   local.tee $1
   i32.const 24
   i32.shr_u
   i32.store8
   i32.const 35052313
   local.get $1
   i32.const 16
   i32.shr_u
   i32.store8
   i32.const 35052314
   local.get $1
   i32.const 8
   i32.shr_u
   i32.store8
   i32.const 35052315
   local.get $1
   i32.store8
  end
  local.get $5
  if
   local.get $0
   local.tee $1
   i32.const 35052288
   i32.add
   local.tee $2
   i32.const 0
   i32.store8
   local.get $2
   i32.const 0
   i32.store8 offset=1
   local.get $2
   i32.const 0
   i32.store8 offset=2
   local.get $2
   i32.const 0
   i32.store8 offset=3
   local.get $0
   i32.const 4
   i32.add
   local.tee $0
   i32.const 35052288
   i32.add
   local.tee $2
   i32.const 116
   i32.store8
   local.get $2
   i32.const 114
   i32.store8 offset=1
   local.get $2
   i32.const 97
   i32.store8 offset=2
   local.get $2
   i32.const 102
   i32.store8 offset=3
   local.get $0
   i32.const 4
   i32.add
   local.tee $0
   i32.const 35052288
   i32.add
   local.tee $2
   i32.const 0
   i32.store8
   local.get $2
   i32.const 0
   i32.store8 offset=1
   local.get $2
   i32.const 0
   i32.store8 offset=2
   local.get $2
   i32.const 0
   i32.store8 offset=3
   local.get $0
   i32.const 4
   i32.add
   local.tee $3
   i32.const 35052288
   i32.add
   local.tee $9
   i32.const 116
   i32.store8
   local.get $9
   i32.const 102
   i32.store8 offset=1
   local.get $9
   i32.const 104
   i32.store8 offset=2
   local.get $9
   i32.const 100
   i32.store8 offset=3
   local.get $3
   i32.const 4
   i32.add
   local.tee $3
   i32.const 35052288
   i32.add
   local.tee $9
   i32.const 0
   i32.store8
   local.get $9
   i32.const 2
   i32.store8 offset=1
   local.get $9
   i32.const 0
   i32.store8 offset=2
   local.get $9
   i32.const 0
   i32.store8 offset=3
   local.get $3
   i32.const 4
   i32.add
   local.tee $3
   i32.const 35052288
   i32.add
   local.tee $9
   i32.const 0
   i32.store8
   local.get $9
   i32.const 0
   i32.store8 offset=1
   local.get $9
   i32.const 0
   i32.store8 offset=2
   local.get $9
   i32.const 2
   i32.store8 offset=3
   local.get $2
   local.get $3
   i32.const 4
   i32.add
   local.tee $3
   local.get $0
   i32.sub
   local.tee $0
   i32.const 24
   i32.shr_u
   i32.store8
   local.get $2
   local.get $0
   i32.const 16
   i32.shr_u
   i32.store8 offset=1
   local.get $2
   local.get $0
   i32.const 8
   i32.shr_u
   i32.store8 offset=2
   local.get $2
   local.get $0
   i32.store8 offset=3
   local.get $3
   i32.const 35052288
   i32.add
   local.tee $0
   i32.const 0
   i32.store8
   local.get $0
   i32.const 0
   i32.store8 offset=1
   local.get $0
   i32.const 0
   i32.store8 offset=2
   local.get $0
   i32.const 0
   i32.store8 offset=3
   local.get $3
   i32.const 4
   i32.add
   local.tee $2
   i32.const 35052288
   i32.add
   local.tee $9
   i32.const 116
   i32.store8
   local.get $9
   i32.const 102
   i32.store8 offset=1
   local.get $9
   i32.const 100
   i32.store8 offset=2
   local.get $9
   i32.const 116
   i32.store8 offset=3
   local.get $2
   i32.const 4
   i32.add
   local.tee $2
   i32.const 35052288
   i32.add
   local.tee $9
   i32.const 1
   i32.store8
   local.get $9
   i32.const 0
   i32.store8 offset=1
   local.get $9
   i32.const 0
   i32.store8 offset=2
   local.get $9
   i32.const 0
   i32.store8 offset=3
   i32.const 21330432
   i64.load
   global.get $assembly/ts_demux/DemuxState.audioSampleRate
   i64.extend_i32_s
   i64.mul
   i64.const 90000
   i64.div_u
   local.tee $4
   i64.const 32
   i64.shr_u
   i64.const 4294967295
   i64.and
   i32.wrap_i64
   local.set $9
   local.get $2
   i32.const 4
   i32.add
   local.tee $2
   i32.const 35052288
   i32.add
   local.tee $11
   i32.const 0
   i32.store8
   local.get $11
   local.get $9
   i32.const 16
   i32.shr_u
   i32.store8 offset=1
   local.get $11
   local.get $9
   i32.const 8
   i32.shr_u
   i32.store8 offset=2
   local.get $11
   local.get $9
   i32.store8 offset=3
   local.get $2
   i32.const 4
   i32.add
   local.tee $2
   i32.const 35052288
   i32.add
   local.tee $9
   local.get $4
   i64.const 4294967295
   i64.and
   i32.wrap_i64
   local.tee $11
   i32.const 24
   i32.shr_u
   i32.store8
   local.get $9
   local.get $11
   i32.const 16
   i32.shr_u
   i32.store8 offset=1
   local.get $9
   local.get $11
   i32.const 8
   i32.shr_u
   i32.store8 offset=2
   local.get $9
   local.get $11
   i32.store8 offset=3
   local.get $0
   local.get $2
   i32.const 4
   i32.add
   local.tee $9
   local.get $3
   i32.sub
   local.tee $2
   i32.const 24
   i32.shr_u
   i32.store8
   local.get $0
   local.get $2
   i32.const 16
   i32.shr_u
   i32.store8 offset=1
   local.get $0
   local.get $2
   i32.const 8
   i32.shr_u
   i32.store8 offset=2
   local.get $0
   local.get $2
   i32.store8 offset=3
   local.get $9
   i32.const 35052288
   i32.add
   local.tee $0
   i32.const 0
   i32.store8
   local.get $0
   i32.const 0
   i32.store8 offset=1
   local.get $0
   i32.const 0
   i32.store8 offset=2
   local.get $0
   i32.const 0
   i32.store8 offset=3
   local.get $9
   i32.const 4
   i32.add
   local.tee $0
   i32.const 35052288
   i32.add
   local.tee $2
   i32.const 116
   i32.store8
   local.get $2
   i32.const 114
   i32.store8 offset=1
   local.get $2
   i32.const 117
   i32.store8 offset=2
   local.get $2
   i32.const 110
   i32.store8 offset=3
   local.get $0
   i32.const 4
   i32.add
   local.tee $0
   i32.const 35052288
   i32.add
   local.tee $2
   i32.const 0
   i32.store8
   local.get $2
   i32.const 0
   i32.store8 offset=1
   local.get $2
   i32.const 3
   i32.store8 offset=2
   local.get $2
   i32.const 1
   i32.store8 offset=3
   local.get $0
   i32.const 4
   i32.add
   local.tee $0
   i32.const 35052288
   i32.add
   local.tee $2
   local.get $8
   i32.const 24
   i32.shr_u
   i32.store8
   local.get $2
   local.get $8
   i32.const 16
   i32.shr_u
   i32.store8 offset=1
   local.get $2
   local.get $8
   i32.const 8
   i32.shr_u
   i32.store8 offset=2
   local.get $2
   local.get $8
   i32.store8 offset=3
   local.get $0
   i32.const 4
   i32.add
   local.tee $3
   i32.const 35052288
   i32.add
   local.tee $0
   i32.const 0
   i32.store8
   local.get $0
   i32.const 0
   i32.store8 offset=1
   local.get $0
   i32.const 0
   i32.store8 offset=2
   local.get $0
   i32.const 0
   i32.store8 offset=3
   local.get $3
   i32.const 4
   i32.add
   local.set $0
   i32.const 0
   local.set $2
   loop $for-loop|2
    local.get $2
    local.get $8
    i32.lt_s
    if
     local.get $0
     i32.const 35052288
     i32.add
     local.tee $11
     local.get $2
     i32.const 2
     i32.shl
     local.tee $12
     i32.const 21395968
     i32.add
     i32.load
     local.tee $13
     i32.const 24
     i32.shr_u
     i32.store8
     local.get $11
     local.get $13
     i32.const 16
     i32.shr_u
     i32.store8 offset=1
     local.get $11
     local.get $13
     i32.const 8
     i32.shr_u
     i32.store8 offset=2
     local.get $11
     local.get $13
     i32.store8 offset=3
     local.get $0
     i32.const 4
     i32.add
     local.tee $0
     i32.const 35052288
     i32.add
     local.tee $11
     local.get $12
     i32.const 21379584
     i32.add
     i32.load
     local.tee $12
     i32.const 24
     i32.shr_u
     i32.store8
     local.get $11
     local.get $12
     i32.const 16
     i32.shr_u
     i32.store8 offset=1
     local.get $11
     local.get $12
     i32.const 8
     i32.shr_u
     i32.store8 offset=2
     local.get $11
     local.get $12
     i32.store8 offset=3
     local.get $0
     i32.const 4
     i32.add
     local.set $0
     local.get $2
     i32.const 1
     i32.add
     local.set $2
     br $for-loop|2
    end
   end
   local.get $9
   i32.const 35052288
   i32.add
   local.tee $2
   local.get $0
   local.get $9
   i32.sub
   local.tee $8
   i32.const 24
   i32.shr_u
   i32.store8
   local.get $2
   local.get $8
   i32.const 16
   i32.shr_u
   i32.store8 offset=1
   local.get $2
   local.get $8
   i32.const 8
   i32.shr_u
   i32.store8 offset=2
   local.get $2
   local.get $8
   i32.store8 offset=3
   local.get $1
   i32.const 35052288
   i32.add
   local.tee $2
   local.get $0
   local.get $1
   i32.sub
   local.tee $1
   i32.const 24
   i32.shr_u
   i32.store8
   local.get $2
   local.get $1
   i32.const 16
   i32.shr_u
   i32.store8 offset=1
   local.get $2
   local.get $1
   i32.const 8
   i32.shr_u
   i32.store8 offset=2
   local.get $2
   local.get $1
   i32.store8 offset=3
  end
  i32.const 35052288
  local.get $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35052289
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35052290
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35052291
  local.get $0
  i32.store8
  local.get $7
  i32.const 0
  i32.ge_s
  if
   local.get $7
   i32.const 35052288
   i32.add
   local.tee $1
   local.get $0
   i32.const 8
   i32.add
   local.tee $2
   i32.const 24
   i32.shr_u
   i32.store8
   local.get $1
   local.get $2
   i32.const 16
   i32.shr_u
   i32.store8 offset=1
   local.get $1
   local.get $2
   i32.const 8
   i32.shr_u
   i32.store8 offset=2
   local.get $1
   local.get $2
   i32.store8 offset=3
  end
  global.get $assembly/ts_demux/DemuxState.videoMdatLen
  i32.const 0
  local.get $6
  select
  local.set $1
  local.get $3
  i32.const 0
  i32.ge_s
  if
   local.get $3
   i32.const 35052288
   i32.add
   local.tee $2
   local.get $0
   i32.const 8
   i32.add
   local.get $1
   i32.add
   local.tee $3
   i32.const 24
   i32.shr_u
   i32.store8
   local.get $2
   local.get $3
   i32.const 16
   i32.shr_u
   i32.store8 offset=1
   local.get $2
   local.get $3
   i32.const 8
   i32.shr_u
   i32.store8 offset=2
   local.get $2
   local.get $3
   i32.store8 offset=3
  end
  global.get $assembly/ts_demux/DemuxState.audioMdatLen
  i32.const 0
  local.get $5
  select
  local.get $1
  i32.add
  local.get $0
  i32.const 8
  i32.add
  i32.add
  i32.const 16777216
  i32.gt_s
  if
   i32.const 0
   global.set $assembly/fmp4_mux/MuxState.mediaLen
   return
  end
  local.get $0
  local.tee $1
  i32.const 35052288
  i32.add
  local.tee $2
  i32.const 0
  i32.store8
  local.get $2
  i32.const 0
  i32.store8 offset=1
  local.get $2
  i32.const 0
  i32.store8 offset=2
  local.get $2
  i32.const 0
  i32.store8 offset=3
  local.get $0
  i32.const 4
  i32.add
  local.tee $0
  i32.const 35052288
  i32.add
  local.tee $2
  i32.const 109
  i32.store8
  local.get $2
  i32.const 100
  i32.store8 offset=1
  local.get $2
  i32.const 97
  i32.store8 offset=2
  local.get $2
  i32.const 116
  i32.store8 offset=3
  local.get $0
  i32.const 4
  i32.add
  local.set $0
  local.get $6
  if
   global.get $assembly/ts_demux/DemuxState.videoMdatLen
   local.tee $2
   i32.const 0
   i32.gt_s
   if
    local.get $0
    i32.const 35052288
    i32.add
    i32.const 21412608
    local.get $2
    memory.copy
    local.get $0
    local.get $2
    i32.add
    local.set $0
   end
  end
  local.get $5
  if
   global.get $assembly/ts_demux/DemuxState.audioMdatLen
   local.tee $2
   i32.const 0
   i32.gt_s
   if
    local.get $0
    i32.const 35052288
    i32.add
    i32.const 33995520
    local.get $2
    memory.copy
    local.get $0
    local.get $2
    i32.add
    local.set $0
   end
  end
  local.get $1
  i32.const 35052288
  i32.add
  local.tee $3
  local.get $0
  local.get $1
  i32.sub
  local.tee $1
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $3
  local.get $1
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $3
  local.get $1
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $3
  local.get $1
  i32.store8 offset=3
  local.get $0
  global.set $assembly/fmp4_mux/MuxState.mediaLen
 )
 (func $assembly/fmp4_mux/buildInitSegmentZeroAlloc (param $0 i32) (param $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  i32.const 35044096
  i32.const 0
  i32.store8
  i32.const 35044097
  i32.const 0
  i32.store8
  i32.const 35044098
  i32.const 0
  i32.store8
  i32.const 35044099
  i32.const 0
  i32.store8
  i32.const 35044100
  i32.const 102
  i32.store8
  i32.const 35044101
  i32.const 116
  i32.store8
  i32.const 35044102
  i32.const 121
  i32.store8
  i32.const 35044103
  i32.const 112
  i32.store8
  i32.const 35044104
  i32.const 105
  i32.store8
  i32.const 35044105
  i32.const 115
  i32.store8
  i32.const 35044106
  i32.const 111
  i32.store8
  i32.const 35044107
  i32.const 53
  i32.store8
  i32.const 35044108
  i32.const 0
  i32.store8
  i32.const 35044109
  i32.const 0
  i32.store8
  i32.const 35044110
  i32.const 0
  i32.store8
  i32.const 35044111
  i32.const 1
  i32.store8
  i32.const 35044112
  i32.const 105
  i32.store8
  i32.const 35044113
  i32.const 115
  i32.store8
  i32.const 35044114
  i32.const 111
  i32.store8
  i32.const 35044115
  i32.const 53
  i32.store8
  local.get $0
  if
   i32.const 35044116
   i32.const 97
   i32.store8
   i32.const 35044117
   i32.const 118
   i32.store8
   i32.const 35044118
   i32.const 99
   i32.store8
  else
   i32.const 35044116
   i32.const 109
   i32.store8
   i32.const 35044117
   i32.const 112
   i32.store8
   i32.const 35044118
   i32.const 52
   i32.store8
  end
  i32.const 35044119
  i32.const 49
  i32.store8
  i32.const 35044096
  i32.const 0
  i32.store8
  i32.const 35044097
  i32.const 0
  i32.store8
  i32.const 35044098
  i32.const 0
  i32.store8
  i32.const 35044099
  i32.const 24
  i32.store8
  i32.const 35044120
  i32.const 0
  i32.store8
  i32.const 35044121
  i32.const 0
  i32.store8
  i32.const 35044122
  i32.const 0
  i32.store8
  i32.const 35044123
  i32.const 0
  i32.store8
  i32.const 35044124
  i32.const 109
  i32.store8
  i32.const 35044125
  i32.const 111
  i32.store8
  i32.const 35044126
  i32.const 111
  i32.store8
  i32.const 35044127
  i32.const 118
  i32.store8
  i32.const 35044128
  i32.const 0
  i32.store8
  i32.const 35044129
  i32.const 0
  i32.store8
  i32.const 35044130
  i32.const 0
  i32.store8
  i32.const 35044131
  i32.const 0
  i32.store8
  i32.const 35044132
  i32.const 109
  i32.store8
  i32.const 35044133
  i32.const 118
  i32.store8
  i32.const 35044134
  i32.const 104
  i32.store8
  i32.const 35044135
  i32.const 100
  i32.store8
  i32.const 35044136
  i32.const 0
  i32.store8
  i32.const 35044137
  i32.const 0
  i32.store8
  i32.const 35044138
  i32.const 0
  i32.store8
  i32.const 35044139
  i32.const 0
  i32.store8
  i32.const 35044140
  i32.const 0
  i32.store8
  i32.const 35044141
  i32.const 0
  i32.store8
  i32.const 35044142
  i32.const 0
  i32.store8
  i32.const 35044143
  i32.const 0
  i32.store8
  i32.const 35044144
  i32.const 0
  i32.store8
  i32.const 35044145
  i32.const 0
  i32.store8
  i32.const 35044146
  i32.const 0
  i32.store8
  i32.const 35044147
  i32.const 0
  i32.store8
  i32.const 35044148
  i32.const 0
  i32.store8
  i32.const 35044149
  i32.const 0
  i32.store8
  i32.const 35044150
  i32.const 3
  i32.store8
  i32.const 35044151
  i32.const 232
  i32.store8
  i32.const 35044152
  i32.const 0
  i32.store8
  i32.const 35044153
  i32.const 0
  i32.store8
  i32.const 35044154
  i32.const 0
  i32.store8
  i32.const 35044155
  i32.const 0
  i32.store8
  i32.const 35044156
  i32.const 0
  i32.store8
  i32.const 35044157
  i32.const 1
  i32.store8
  i32.const 35044158
  i32.const 0
  i32.store8
  i32.const 35044159
  i32.const 0
  i32.store8
  i32.const 35044160
  i32.const 1
  i32.store8
  i32.const 35044161
  i32.const 0
  i32.store8
  i32.const 35044162
  i32.const 0
  i32.const 10
  memory.fill
  i32.const 35044172
  i32.const 0
  i32.store8
  i32.const 35044173
  i32.const 1
  i32.store8
  i32.const 35044174
  i32.const 0
  i32.store8
  i32.const 35044175
  i32.const 0
  i32.store8
  i32.const 35044176
  i32.const 0
  i32.store8
  i32.const 35044177
  i32.const 0
  i32.store8
  i32.const 35044178
  i32.const 0
  i32.store8
  i32.const 35044179
  i32.const 0
  i32.store8
  i32.const 35044180
  i32.const 0
  i32.store8
  i32.const 35044181
  i32.const 0
  i32.store8
  i32.const 35044182
  i32.const 0
  i32.store8
  i32.const 35044183
  i32.const 0
  i32.store8
  i32.const 35044184
  i32.const 0
  i32.store8
  i32.const 35044185
  i32.const 0
  i32.store8
  i32.const 35044186
  i32.const 0
  i32.store8
  i32.const 35044187
  i32.const 0
  i32.store8
  i32.const 35044188
  i32.const 0
  i32.store8
  i32.const 35044189
  i32.const 1
  i32.store8
  i32.const 35044190
  i32.const 0
  i32.store8
  i32.const 35044191
  i32.const 0
  i32.store8
  i32.const 35044192
  i32.const 0
  i32.store8
  i32.const 35044193
  i32.const 0
  i32.store8
  i32.const 35044194
  i32.const 0
  i32.store8
  i32.const 35044195
  i32.const 0
  i32.store8
  i32.const 35044196
  i32.const 0
  i32.store8
  i32.const 35044197
  i32.const 0
  i32.store8
  i32.const 35044198
  i32.const 0
  i32.store8
  i32.const 35044199
  i32.const 0
  i32.store8
  i32.const 35044200
  i32.const 0
  i32.store8
  i32.const 35044201
  i32.const 0
  i32.store8
  i32.const 35044202
  i32.const 0
  i32.store8
  i32.const 35044203
  i32.const 0
  i32.store8
  i32.const 35044204
  i32.const 64
  i32.store8
  i32.const 35044205
  i32.const 0
  i32.store8
  i32.const 35044206
  i32.const 0
  i32.store8
  i32.const 35044207
  i32.const 0
  i32.store8
  i32.const 35044208
  i32.const 0
  i32.const 24
  memory.fill
  i32.const 35044232
  i32.const 0
  i32.store8
  i32.const 35044233
  i32.const 0
  i32.store8
  i32.const 35044234
  i32.const 0
  i32.store8
  i32.const 35044235
  i32.const 3
  i32.store8
  i32.const 35044128
  i32.const 0
  i32.store8
  i32.const 35044129
  i32.const 0
  i32.store8
  i32.const 35044130
  i32.const 0
  i32.store8
  i32.const 35044131
  i32.const 108
  i32.store8
  local.get $0
  if (result i32)
   call $assembly/fmp4_mux/writeVideoTrak
  else
   i32.const 140
  end
  local.set $3
  local.get $1
  if
   local.get $3
   call $assembly/fmp4_mux/writeAudioTrak
   local.set $3
  end
  local.get $3
  i32.const 35044096
  i32.add
  local.tee $2
  i32.const 0
  i32.store8
  local.get $2
  i32.const 0
  i32.store8 offset=1
  local.get $2
  i32.const 0
  i32.store8 offset=2
  local.get $2
  i32.const 0
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $2
  i32.const 109
  i32.store8
  local.get $2
  i32.const 118
  i32.store8 offset=1
  local.get $2
  i32.const 101
  i32.store8 offset=2
  local.get $2
  i32.const 120
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.set $2
  local.get $0
  if
   local.get $2
   i32.const 35044096
   i32.add
   local.tee $6
   i32.const 0
   i32.store8
   local.get $6
   i32.const 0
   i32.store8 offset=1
   local.get $6
   i32.const 0
   i32.store8 offset=2
   local.get $6
   i32.const 0
   i32.store8 offset=3
   local.get $2
   i32.const 4
   i32.add
   local.tee $5
   i32.const 35044096
   i32.add
   local.tee $4
   i32.const 116
   i32.store8
   local.get $4
   i32.const 114
   i32.store8 offset=1
   local.get $4
   i32.const 101
   i32.store8 offset=2
   local.get $4
   i32.const 120
   i32.store8 offset=3
   local.get $5
   i32.const 4
   i32.add
   local.tee $5
   i32.const 35044096
   i32.add
   local.tee $4
   i32.const 0
   i32.store8
   local.get $4
   i32.const 0
   i32.store8 offset=1
   local.get $4
   i32.const 0
   i32.store8 offset=2
   local.get $4
   i32.const 0
   i32.store8 offset=3
   local.get $5
   i32.const 4
   i32.add
   local.tee $5
   i32.const 35044096
   i32.add
   local.tee $4
   i32.const 0
   i32.store8
   local.get $4
   i32.const 0
   i32.store8 offset=1
   local.get $4
   i32.const 0
   i32.store8 offset=2
   local.get $4
   i32.const 1
   i32.store8 offset=3
   local.get $5
   i32.const 4
   i32.add
   local.tee $5
   i32.const 35044096
   i32.add
   local.tee $4
   i32.const 0
   i32.store8
   local.get $4
   i32.const 0
   i32.store8 offset=1
   local.get $4
   i32.const 0
   i32.store8 offset=2
   local.get $4
   i32.const 1
   i32.store8 offset=3
   local.get $5
   i32.const 4
   i32.add
   local.tee $5
   i32.const 35044096
   i32.add
   local.tee $4
   i32.const 0
   i32.store8
   local.get $4
   i32.const 0
   i32.store8 offset=1
   local.get $4
   i32.const 0
   i32.store8 offset=2
   local.get $4
   i32.const 0
   i32.store8 offset=3
   local.get $5
   i32.const 4
   i32.add
   local.tee $5
   i32.const 35044096
   i32.add
   local.tee $4
   i32.const 0
   i32.store8
   local.get $4
   i32.const 0
   i32.store8 offset=1
   local.get $4
   i32.const 0
   i32.store8 offset=2
   local.get $4
   i32.const 0
   i32.store8 offset=3
   local.get $5
   i32.const 4
   i32.add
   local.tee $5
   i32.const 35044096
   i32.add
   local.tee $4
   i32.const 0
   i32.store8
   local.get $4
   i32.const 1
   i32.store8 offset=1
   local.get $4
   i32.const 0
   i32.store8 offset=2
   local.get $4
   i32.const 0
   i32.store8 offset=3
   local.get $6
   local.get $5
   i32.const 4
   i32.add
   local.tee $4
   local.get $2
   i32.sub
   local.tee $2
   i32.const 24
   i32.shr_u
   i32.store8
   local.get $6
   local.get $2
   i32.const 16
   i32.shr_u
   i32.store8 offset=1
   local.get $6
   local.get $2
   i32.const 8
   i32.shr_u
   i32.store8 offset=2
   local.get $6
   local.get $2
   i32.store8 offset=3
   local.get $4
   local.set $2
  end
  local.get $1
  if
   local.get $2
   i32.const 35044096
   i32.add
   local.tee $7
   i32.const 0
   i32.store8
   local.get $7
   i32.const 0
   i32.store8 offset=1
   local.get $7
   i32.const 0
   i32.store8 offset=2
   local.get $7
   i32.const 0
   i32.store8 offset=3
   local.get $2
   i32.const 4
   i32.add
   local.tee $6
   i32.const 35044096
   i32.add
   local.tee $5
   i32.const 116
   i32.store8
   local.get $5
   i32.const 114
   i32.store8 offset=1
   local.get $5
   i32.const 101
   i32.store8 offset=2
   local.get $5
   i32.const 120
   i32.store8 offset=3
   local.get $6
   i32.const 4
   i32.add
   local.tee $6
   i32.const 35044096
   i32.add
   local.tee $5
   i32.const 0
   i32.store8
   local.get $5
   i32.const 0
   i32.store8 offset=1
   local.get $5
   i32.const 0
   i32.store8 offset=2
   local.get $5
   i32.const 0
   i32.store8 offset=3
   local.get $6
   i32.const 4
   i32.add
   local.tee $6
   i32.const 35044096
   i32.add
   local.tee $5
   i32.const 0
   i32.store8
   local.get $5
   i32.const 0
   i32.store8 offset=1
   local.get $5
   i32.const 0
   i32.store8 offset=2
   local.get $5
   i32.const 2
   i32.store8 offset=3
   local.get $6
   i32.const 4
   i32.add
   local.tee $6
   i32.const 35044096
   i32.add
   local.tee $5
   i32.const 0
   i32.store8
   local.get $5
   i32.const 0
   i32.store8 offset=1
   local.get $5
   i32.const 0
   i32.store8 offset=2
   local.get $5
   i32.const 1
   i32.store8 offset=3
   local.get $6
   i32.const 4
   i32.add
   local.tee $6
   i32.const 35044096
   i32.add
   local.tee $5
   i32.const 0
   i32.store8
   local.get $5
   i32.const 0
   i32.store8 offset=1
   local.get $5
   i32.const 0
   i32.store8 offset=2
   local.get $5
   i32.const 0
   i32.store8 offset=3
   local.get $6
   i32.const 4
   i32.add
   local.tee $6
   i32.const 35044096
   i32.add
   local.tee $5
   i32.const 0
   i32.store8
   local.get $5
   i32.const 0
   i32.store8 offset=1
   local.get $5
   i32.const 0
   i32.store8 offset=2
   local.get $5
   i32.const 0
   i32.store8 offset=3
   local.get $6
   i32.const 4
   i32.add
   local.tee $6
   i32.const 35044096
   i32.add
   local.tee $5
   i32.const 0
   i32.store8
   local.get $5
   i32.const 1
   i32.store8 offset=1
   local.get $5
   i32.const 0
   i32.store8 offset=2
   local.get $5
   i32.const 0
   i32.store8 offset=3
   local.get $7
   local.get $6
   i32.const 4
   i32.add
   local.tee $5
   local.get $2
   i32.sub
   local.tee $2
   i32.const 24
   i32.shr_u
   i32.store8
   local.get $7
   local.get $2
   i32.const 16
   i32.shr_u
   i32.store8 offset=1
   local.get $7
   local.get $2
   i32.const 8
   i32.shr_u
   i32.store8 offset=2
   local.get $7
   local.get $2
   i32.store8 offset=3
   local.get $5
   local.set $2
  end
  local.get $3
  i32.const 35044096
  i32.add
  local.tee $4
  local.get $2
  local.get $3
  i32.sub
  local.tee $3
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $4
  local.get $3
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $4
  local.get $3
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $4
  local.get $3
  i32.store8 offset=3
  i32.const 35044120
  local.get $2
  i32.const 24
  i32.sub
  local.tee $3
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044121
  local.get $3
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044122
  local.get $3
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044123
  local.get $3
  i32.store8
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.initDirty
  i32.const 1
  global.set $assembly/fmp4_mux/MuxState.initBuilt
  local.get $0
  i32.const 0
  i32.ne
  global.set $assembly/fmp4_mux/MuxState.initHasVideo
  local.get $1
  i32.const 0
  i32.ne
  global.set $assembly/fmp4_mux/MuxState.initHasAudio
  local.get $2
  global.set $assembly/fmp4_mux/MuxState.initLen
 )
 (func $~start
  i32.const 3072
  global.set $assembly/arena/Arena.current
 )
 (func $assembly/ts_demux/demuxTsBuffer (param $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoPesLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioPesLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoSampleCount
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioSampleCount
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoMdatLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioMdatLen
  loop $while-continue|0
   local.get $2
   i32.const 188
   i32.add
   local.get $0
   i32.le_s
   if
    local.get $2
    i32.const 36864
    i32.add
    i32.load8_u
    i32.const 71
    i32.ne
    if
     local.get $2
     i32.const 1
     i32.add
     local.set $2
     br $while-continue|0
    end
    local.get $2
    i32.const 188
    i32.add
    local.get $0
    i32.lt_s
    if (result i32)
     local.get $2
     i32.const 37052
     i32.add
     i32.load8_u
     i32.const 71
     i32.ne
    else
     i32.const 0
    end
    if
     local.get $2
     i32.const 1
     i32.add
     local.set $2
     br $while-continue|0
    end
    global.get $assembly/ts_demux/DemuxState.processedPackets
    i32.const 1
    i32.add
    global.set $assembly/ts_demux/DemuxState.processedPackets
    local.get $2
    i32.const 36865
    i32.add
    i32.load8_u
    local.tee $1
    i32.const 64
    i32.and
    i32.const 0
    i32.ne
    local.set $4
    local.get $2
    i32.const 36866
    i32.add
    i32.load8_u
    local.get $1
    i32.const 31
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.set $5
    local.get $2
    i32.const 4
    i32.add
    local.set $1
    local.get $2
    i32.const 188
    i32.add
    local.set $3
    local.get $2
    i32.const 36867
    i32.add
    i32.load8_u
    i32.const 4
    i32.shr_u
    i32.const 3
    i32.and
    local.tee $6
    i32.const 2
    i32.and
    if
     local.get $1
     local.get $3
     i32.ge_s
     if
      local.get $3
      local.set $2
      br $while-continue|0
     end
     local.get $1
     local.get $1
     i32.const 36864
     i32.add
     i32.load8_u
     i32.const 1
     i32.add
     i32.add
     local.set $1
    end
    local.get $6
    i32.const 1
    i32.and
    local.get $1
    local.get $3
    i32.lt_s
    i32.and
    if
     local.get $5
     if
      local.get $5
      global.get $assembly/ts_demux/DemuxState.pmtPid
      i32.eq
      global.get $assembly/ts_demux/DemuxState.pmtPid
      i32.const 0
      i32.ge_s
      i32.and
      if
       block $__inlined_func$assembly/ts_demux/parsePmt$28
        local.get $4
        if
         local.get $1
         local.get $3
         i32.ge_s
         br_if $__inlined_func$assembly/ts_demux/parsePmt$28
         local.get $1
         local.get $1
         i32.const 36864
         i32.add
         i32.load8_u
         i32.const 1
         i32.add
         i32.add
         local.set $1
        end
        local.get $1
        i32.const 12
        i32.add
        local.tee $4
        local.get $3
        i32.gt_s
        br_if $__inlined_func$assembly/ts_demux/parsePmt$28
        local.get $1
        i32.const 36864
        i32.add
        i32.load8_u
        i32.const 2
        i32.ne
        br_if $__inlined_func$assembly/ts_demux/parsePmt$28
        local.get $3
        local.get $1
        local.get $1
        i32.const 36866
        i32.add
        i32.load8_u
        local.get $1
        i32.const 36865
        i32.add
        i32.load8_u
        i32.const 15
        i32.and
        i32.const 8
        i32.shl
        i32.or
        i32.add
        i32.const 1
        i32.sub
        local.tee $5
        local.get $3
        local.get $5
        i32.lt_s
        select
        local.set $7
        local.get $4
        local.get $1
        i32.const 36875
        i32.add
        i32.load8_u
        local.get $1
        i32.const 36874
        i32.add
        i32.load8_u
        i32.const 15
        i32.and
        i32.const 8
        i32.shl
        i32.or
        i32.add
        local.set $4
        i32.const 0
        local.set $3
        i32.const 0
        local.set $1
        loop $while-continue|03
         local.get $4
         i32.const 5
         i32.add
         local.get $7
         i32.le_s
         if
          local.get $4
          i32.const 36866
          i32.add
          i32.load8_u
          local.get $4
          i32.const 36865
          i32.add
          i32.load8_u
          i32.const 31
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.set $5
          local.get $4
          i32.const 36868
          i32.add
          i32.load8_u
          local.get $4
          i32.const 36867
          i32.add
          i32.load8_u
          i32.const 15
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.set $8
          local.get $3
          i32.eqz
          local.get $4
          i32.const 36864
          i32.add
          i32.load8_u
          local.tee $6
          i32.const 27
          i32.eq
          i32.and
          if
           local.get $5
           global.set $assembly/ts_demux/DemuxState.videoPid
           i32.const 1
           local.set $3
          else
           local.get $1
           i32.eqz
           local.get $6
           i32.const 15
           i32.eq
           i32.and
           if
            local.get $5
            global.set $assembly/ts_demux/DemuxState.audioPid
            i32.const 1
            local.set $1
           end
          end
          local.get $4
          local.get $8
          i32.const 5
          i32.add
          i32.add
          local.set $4
          br $while-continue|03
         end
        end
       end
      else
       local.get $3
       local.get $1
       i32.sub
       local.set $3
       local.get $5
       global.get $assembly/ts_demux/DemuxState.videoPid
       i32.eq
       global.get $assembly/ts_demux/DemuxState.videoPid
       i32.const 0
       i32.ge_s
       i32.and
       if
        global.get $assembly/ts_demux/DemuxState.videoPesLen
        i32.const 0
        i32.gt_s
        local.get $4
        i32.and
        if
         call $assembly/ts_demux/flushVideoPes
        end
        global.get $assembly/ts_demux/DemuxState.videoPesLen
        local.get $3
        i32.add
        local.tee $4
        i32.const 4194304
        i32.le_s
        if
         global.get $assembly/ts_demux/DemuxState.videoPesLen
         i32.const 16814080
         i32.add
         local.get $1
         i32.const 36864
         i32.add
         local.get $3
         memory.copy
         local.get $4
         global.set $assembly/ts_demux/DemuxState.videoPesLen
        end
       else
        local.get $5
        global.get $assembly/ts_demux/DemuxState.audioPid
        i32.eq
        global.get $assembly/ts_demux/DemuxState.audioPid
        i32.const 0
        i32.ge_s
        i32.and
        if
         global.get $assembly/ts_demux/DemuxState.audioPesLen
         i32.const 0
         i32.gt_s
         local.get $4
         i32.and
         if
          call $assembly/ts_demux/flushAudioPes
         end
         global.get $assembly/ts_demux/DemuxState.audioPesLen
         local.get $3
         i32.add
         local.tee $4
         i32.const 262144
         i32.le_s
         if
          global.get $assembly/ts_demux/DemuxState.audioPesLen
          i32.const 21008384
          i32.add
          local.get $1
          i32.const 36864
          i32.add
          local.get $3
          memory.copy
          local.get $4
          global.set $assembly/ts_demux/DemuxState.audioPesLen
         end
        end
       end
      end
     else
      block $__inlined_func$assembly/ts_demux/parsePat$27
       local.get $4
       if
        local.get $1
        local.get $3
        i32.ge_s
        br_if $__inlined_func$assembly/ts_demux/parsePat$27
        local.get $1
        local.get $1
        i32.const 36864
        i32.add
        i32.load8_u
        i32.const 1
        i32.add
        i32.add
        local.set $1
       end
       local.get $3
       local.get $1
       i32.const 8
       i32.add
       local.tee $4
       i32.lt_s
       br_if $__inlined_func$assembly/ts_demux/parsePat$27
       local.get $1
       i32.const 36864
       i32.add
       i32.load8_u
       br_if $__inlined_func$assembly/ts_demux/parsePat$27
       local.get $3
       local.get $1
       local.get $1
       i32.const 36866
       i32.add
       i32.load8_u
       local.get $1
       i32.const 36865
       i32.add
       i32.load8_u
       i32.const 15
       i32.and
       i32.const 8
       i32.shl
       i32.or
       i32.add
       i32.const 1
       i32.sub
       local.tee $1
       local.get $1
       local.get $3
       i32.gt_s
       select
       local.set $1
       loop $while-continue|01
        local.get $4
        i32.const 4
        i32.add
        local.get $1
        i32.le_s
        if
         local.get $4
         i32.const 36867
         i32.add
         i32.load8_u
         local.get $4
         i32.const 36866
         i32.add
         i32.load8_u
         i32.const 31
         i32.and
         i32.const 8
         i32.shl
         i32.or
         local.set $3
         local.get $4
         i32.const 36865
         i32.add
         i32.load8_u
         local.get $4
         i32.const 36864
         i32.add
         i32.load8_u
         i32.const 8
         i32.shl
         i32.or
         if
          local.get $3
          global.set $assembly/ts_demux/DemuxState.pmtPid
          br $__inlined_func$assembly/ts_demux/parsePat$27
         end
         local.get $4
         i32.const 4
         i32.add
         local.set $4
         br $while-continue|01
        end
       end
      end
     end
    end
    local.get $2
    i32.const 188
    i32.add
    local.set $2
    br $while-continue|0
   end
  end
  global.get $assembly/ts_demux/DemuxState.videoPesLen
  i32.const 0
  i32.gt_s
  if
   call $assembly/ts_demux/flushVideoPes
  end
  global.get $assembly/ts_demux/DemuxState.audioPesLen
  i32.const 0
  i32.gt_s
  if
   call $assembly/ts_demux/flushAudioPes
  end
 )
 (func $assembly/ts_demux/demuxRawAacBuffer (param $0 i32)
  (local $1 i32)
  (local $2 i64)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoPesLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioPesLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoSampleCount
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioSampleCount
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoMdatLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioMdatLen
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.videoPid
  i32.const 257
  global.set $assembly/ts_demux/DemuxState.audioPid
  global.get $assembly/ts_demux/DemuxState.expectedAudioPts90k
  local.set $2
  local.get $0
  i32.const 10
  i32.ge_s
  if (result i32)
   i32.const 36864
   i32.load8_u
   i32.const 73
   i32.eq
  else
   i32.const 0
  end
  if (result i32)
   i32.const 36865
   i32.load8_u
   i32.const 68
   i32.eq
  else
   i32.const 0
  end
  if (result i32)
   i32.const 36866
   i32.load8_u
   i32.const 51
   i32.eq
  else
   i32.const 0
  end
  if
   i32.const 36867
   i32.load8_u
   local.set $5
   local.get $0
   i32.const 36873
   i32.load8_u
   i32.const 127
   i32.and
   i32.const 36870
   i32.load8_u
   i32.const 127
   i32.and
   i32.const 21
   i32.shl
   i32.const 36871
   i32.load8_u
   i32.const 127
   i32.and
   i32.const 14
   i32.shl
   i32.or
   i32.const 36872
   i32.load8_u
   i32.const 127
   i32.and
   i32.const 7
   i32.shl
   i32.or
   i32.or
   i32.const 10
   i32.add
   local.tee $1
   local.get $0
   local.get $1
   i32.lt_s
   select
   local.tee $3
   i32.const 14
   i32.ge_s
   i32.const 0
   i32.const 36869
   i32.load8_u
   i32.const 64
   i32.and
   select
   if (result i32)
    i32.const 4
    local.get $5
    i32.const 4
    i32.ge_u
    if (result i32)
     i32.const 36877
     i32.load8_u
     i32.const 127
     i32.and
     i32.const 36874
     i32.load8_u
     i32.const 127
     i32.and
     i32.const 21
     i32.shl
     i32.const 36875
     i32.load8_u
     i32.const 127
     i32.and
     i32.const 14
     i32.shl
     i32.or
     i32.const 36876
     i32.load8_u
     i32.const 127
     i32.and
     i32.const 7
     i32.shl
     i32.or
     i32.or
    else
     i32.const 36877
     i32.load8_u
     i32.const 36874
     i32.load8_u
     i32.const 24
     i32.shl
     i32.const 36875
     i32.load8_u
     i32.const 16
     i32.shl
     i32.or
     i32.const 36876
     i32.load8_u
     i32.const 8
     i32.shl
     i32.or
     i32.or
    end
    local.tee $1
    local.get $1
    i32.const 4
    i32.lt_s
    select
    i32.const 10
    i32.add
   else
    i32.const 10
   end
   local.set $1
   loop $while-continue|0
    local.get $1
    i32.const 10
    i32.add
    local.get $3
    i32.le_s
    if
     block $while-break|0
      local.get $1
      i32.const 36864
      i32.add
      i32.load8_u
      local.tee $8
      i32.eqz
      br_if $while-break|0
      local.get $1
      i32.const 36865
      i32.add
      i32.load8_u
      local.get $1
      i32.const 36866
      i32.add
      i32.load8_u
      local.set $6
      local.get $1
      i32.const 36867
      i32.add
      i32.load8_u
      local.set $7
      local.get $5
      i32.const 4
      i32.ge_u
      if (result i32)
       local.get $1
       i32.const 36868
       i32.add
       local.tee $10
       i32.load8_u offset=3
       i32.const 127
       i32.and
       local.get $10
       i32.load8_u
       i32.const 127
       i32.and
       i32.const 21
       i32.shl
       local.get $10
       i32.load8_u offset=1
       i32.const 127
       i32.and
       i32.const 14
       i32.shl
       i32.or
       local.get $10
       i32.load8_u offset=2
       i32.const 127
       i32.and
       i32.const 7
       i32.shl
       i32.or
       i32.or
      else
       local.get $1
       i32.const 36868
       i32.add
       local.tee $10
       i32.load8_u offset=3
       local.get $10
       i32.load8_u
       i32.const 24
       i32.shl
       local.get $10
       i32.load8_u offset=1
       i32.const 16
       i32.shl
       i32.or
       local.get $10
       i32.load8_u offset=2
       i32.const 8
       i32.shl
       i32.or
       i32.or
      end
      local.tee $10
      local.get $1
      i32.const 10
      i32.add
      i32.add
      local.get $3
      i32.gt_s
      local.get $10
      i32.const 0
      i32.le_s
      i32.or
      br_if $while-break|0
      i32.const 82
      i32.eq
      local.get $8
      i32.const 80
      i32.eq
      i32.and
      local.get $6
      i32.const 73
      i32.eq
      i32.and
      local.get $7
      i32.const 86
      i32.eq
      i32.and
      local.get $10
      i32.const 53
      i32.ge_s
      i32.and
      if
       local.get $1
       i32.const 36874
       i32.add
       local.tee $6
       i32.load8_u
       i32.const 99
       i32.ne
       if (result i32)
        i32.const 1
       else
        local.get $6
        i32.load8_u offset=1
        i32.const 111
        i32.ne
       end
       if (result i32)
        i32.const 1
       else
        local.get $6
        i32.load8_u offset=2
        i32.const 109
        i32.ne
       end
       if (result i32)
        i32.const 1
       else
        local.get $6
        i32.load8_u offset=3
        i32.const 46
        i32.ne
       end
       if (result i32)
        i32.const 1
       else
        local.get $6
        i32.load8_u offset=44
       end
       if (result i32)
        i32.const 0
       else
        local.get $6
        i32.load8_u offset=20
        i32.const 116
        i32.eq
        if (result i32)
         local.get $6
         i32.load8_u offset=29
         i32.const 83
         i32.eq
        else
         i32.const 0
        end
        if (result i32)
         local.get $6
         i32.load8_u offset=35
         i32.const 84
         i32.eq
        else
         i32.const 0
        end
        if (result i32)
         local.get $6
         i32.load8_u offset=40
         i32.const 116
         i32.eq
        else
         i32.const 0
        end
        if (result i32)
         local.get $6
         i32.load8_u offset=43
         i32.const 112
         i32.eq
        else
         i32.const 0
        end
       end
       if
        local.get $6
        i32.const 45
        i32.add
        local.set $1
        i64.const 0
        local.set $2
        loop $for-loop|1
         local.get $4
         i32.const 8
         i32.lt_s
         if
          local.get $1
          local.get $4
          i32.add
          i64.load8_u
          local.get $2
          i64.const 8
          i64.shl
          i64.or
          local.set $2
          local.get $4
          i32.const 1
          i32.add
          local.set $4
          br $for-loop|1
         end
        end
        local.get $2
        i64.const 8589934591
        i64.and
        local.set $2
        br $while-break|0
       end
      end
      local.get $1
      local.get $10
      i32.const 10
      i32.add
      i32.add
      local.set $1
      br $while-continue|0
     end
    end
   end
  end
  i32.const 36864
  local.get $3
  local.get $0
  local.get $2
  call $assembly/ts_demux/scanAdtsFrames
 )
 (func $assembly/index/secure_wipe
  i32.const 1024
  i32.const 0
  i32.const 51828480
  memory.fill
  i32.const 3072
  global.set $assembly/arena/Arena.current
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.pmtPid
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.videoPid
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.audioPid
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoPesLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioPesLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.spsLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.ppsLen
  i32.const 2
  global.set $assembly/ts_demux/DemuxState.audioProfile
  i32.const 3
  global.set $assembly/ts_demux/DemuxState.audioFreqIdx
  i32.const 2
  global.set $assembly/ts_demux/DemuxState.audioChannels
  i32.const 48000
  global.set $assembly/ts_demux/DemuxState.audioSampleRate
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.hasAudioConfig
  i32.const 1
  global.set $assembly/ts_demux/DemuxState.initDirty
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.processedPackets
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.keyframeCount
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.lastPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.lastVideoPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.lastVideoDts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.hasVideoDts
  i32.const 3000
  global.set $assembly/ts_demux/DemuxState.lastVideoDur
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.expectedAudioPts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoSampleCount
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioSampleCount
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoMdatLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioMdatLen
  i32.const 66
  global.set $assembly/bitstream/SpsMetadata.profile
  i32.const 224
  global.set $assembly/bitstream/SpsMetadata.compat
  i32.const 30
  global.set $assembly/bitstream/SpsMetadata.level
  i32.const 1280
  global.set $assembly/bitstream/SpsMetadata.width
  i32.const 720
  global.set $assembly/bitstream/SpsMetadata.height
  i32.const 1
  global.set $assembly/fmp4_mux/MuxState.seqNumber
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initLen
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.mediaLen
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initBuilt
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initHasVideo
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initHasAudio
 )
 (func $assembly/index/resetState
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.pmtPid
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.videoPid
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.audioPid
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoPesLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioPesLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.spsLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.ppsLen
  i32.const 2
  global.set $assembly/ts_demux/DemuxState.audioProfile
  i32.const 3
  global.set $assembly/ts_demux/DemuxState.audioFreqIdx
  i32.const 2
  global.set $assembly/ts_demux/DemuxState.audioChannels
  i32.const 48000
  global.set $assembly/ts_demux/DemuxState.audioSampleRate
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.hasAudioConfig
  i32.const 1
  global.set $assembly/ts_demux/DemuxState.initDirty
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.processedPackets
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.keyframeCount
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.lastPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.lastVideoPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.lastVideoDts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.hasVideoDts
  i32.const 3000
  global.set $assembly/ts_demux/DemuxState.lastVideoDur
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.expectedAudioPts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoSampleCount
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioSampleCount
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoMdatLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.audioMdatLen
  i32.const 66
  global.set $assembly/bitstream/SpsMetadata.profile
  i32.const 224
  global.set $assembly/bitstream/SpsMetadata.compat
  i32.const 30
  global.set $assembly/bitstream/SpsMetadata.level
  i32.const 1280
  global.set $assembly/bitstream/SpsMetadata.width
  i32.const 720
  global.set $assembly/bitstream/SpsMetadata.height
  i32.const 1
  global.set $assembly/fmp4_mux/MuxState.seqNumber
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initLen
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.mediaLen
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initBuilt
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initHasVideo
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initHasAudio
  i32.const 3072
  global.set $assembly/arena/Arena.current
 )
 (func $assembly/index/remuxTsSegment (param $0 i32) (result i32)
  i32.const 1024
  local.get $0
  i32.store
  i32.const 1028
  i32.const 0
  i32.store
  call $assembly/index/runRemuxFromParams
 )
 (func $assembly/index/remuxAacSegment (param $0 i32) (result i32)
  i32.const 1024
  local.get $0
  i32.store
  i32.const 1028
  i32.const 1
  i32.store
  call $assembly/index/runRemuxFromParams
 )
 (func $assembly/index/getSpectrumOutPtr (result i32)
  i32.const 21412352
 )
 (func $assembly/index/getParamOutPtr (result i32)
  i32.const 2048
 )
 (func $assembly/index/getParamInPtr (result i32)
  i32.const 1024
 )
 (func $assembly/index/getMediaSegmentPtr (result i32)
  i32.const 35052288
 )
 (func $assembly/index/getMediaSegmentLen (result i32)
  i32.const 2056
  i32.load
 )
 (func $assembly/index/getMaxInputSize (result i32)
  i32.const 16777216
 )
 (func $assembly/index/getInputPtr (result i32)
  i32.const 36864
 )
 (func $assembly/index/getInitSegmentPtr (result i32)
  i32.const 35044096
 )
 (func $assembly/index/getInitSegmentLen (result i32)
  i32.const 2052
  i32.load
 )
 (func $assembly/index/crc32 (param $0 i32) (param $1 i32) (result i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  local.get $1
  i32.const 0
  i32.le_s
  if (result i32)
   i32.const 0
  else
   i32.const 35844
   i32.load
   i32.eqz
   if
    loop $for-loop|0
     local.get $2
     i32.const 256
     i32.lt_u
     if
      local.get $2
      local.set $3
      i32.const 0
      local.set $4
      loop $for-loop|1
       local.get $4
       i32.const 8
       i32.lt_s
       if
        i32.const 0
        local.get $3
        i32.const 1
        i32.and
        i32.sub
        i32.const -306674912
        i32.and
        local.get $3
        i32.const 1
        i32.shr_u
        i32.xor
        local.set $3
        local.get $4
        i32.const 1
        i32.add
        local.set $4
        br $for-loop|1
       end
      end
      local.get $2
      i32.const 2
      i32.shl
      i32.const 35840
      i32.add
      local.get $3
      i32.store
      local.get $2
      i32.const 1
      i32.add
      local.set $2
      br $for-loop|0
     end
    end
   end
   i32.const -1
   local.set $2
   i32.const 0
   local.set $3
   loop $for-loop|00
    local.get $1
    local.get $3
    i32.gt_s
    if
     local.get $2
     local.get $0
     local.get $3
     i32.add
     i32.load8_u
     i32.xor
     i32.const 255
     i32.and
     i32.const 2
     i32.shl
     i32.const 35840
     i32.add
     i32.load
     local.get $2
     i32.const 8
     i32.shr_u
     i32.xor
     local.set $2
     local.get $3
     i32.const 1
     i32.add
     local.set $3
     br $for-loop|00
    end
   end
   local.get $2
   i32.const -1
   i32.xor
  end
 )
 (func $assembly/index/computeThroughputKbps (param $0 i32) (param $1 f64) (result f64)
  local.get $1
  f64.const 0
  f64.le
  if
   f64.const 0
   return
  end
  local.get $0
  f64.convert_i32_s
  f64.const 8
  f64.mul
  local.get $1
  f64.div
 )
 (func $assembly/index/computeSpectrumBars (param $0 i32) (param $1 i32)
  (local $2 i32)
  (local $3 f32)
  (local $4 i32)
  (local $5 f32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  local.get $0
  i32.const 0
  i32.le_s
  i32.const 64
  local.get $1
  local.get $1
  i32.const 64
  i32.ge_s
  select
  local.tee $6
  i32.const 0
  i32.le_s
  i32.or
  if
   return
  end
  i32.const 1
  local.get $0
  i32.const 3
  i32.mul
  i32.const 4
  i32.div_s
  local.tee $1
  local.get $1
  i32.const 0
  i32.le_s
  select
  local.set $7
  loop $for-loop|0
   local.get $4
   local.get $6
   i32.lt_s
   if
    local.get $4
    local.get $7
    i32.mul
    local.get $6
    i32.div_s
    local.tee $1
    i32.const 1
    i32.add
    local.tee $2
    local.get $4
    i32.const 1
    i32.add
    local.get $7
    i32.mul
    local.get $6
    i32.div_s
    local.tee $8
    local.get $2
    local.get $8
    i32.gt_s
    select
    local.set $8
    f32.const 0
    local.set $3
    i32.const 0
    local.set $2
    loop $for-loop|1
     local.get $1
     local.get $8
     i32.lt_s
     local.get $0
     local.get $1
     i32.gt_s
     i32.and
     if
      local.get $3
      local.get $1
      i32.const 36864
      i32.add
      i32.load8_u
      f32.convert_i32_u
      f32.const 255
      f32.div
      f32.add
      local.set $3
      local.get $2
      i32.const 1
      i32.add
      local.set $2
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|1
     end
    end
    local.get $4
    i32.const 2
    i32.shl
    i32.const 21412352
    i32.add
    local.tee $1
    f32.load
    local.set $5
    local.get $1
    local.get $3
    local.get $2
    f32.convert_i32_s
    f32.div
    f32.const 0
    local.get $2
    i32.const 0
    i32.gt_s
    select
    local.tee $3
    local.get $5
    f32.gt
    if (result f32)
     local.get $5
     local.get $3
     local.get $5
     f32.sub
     f32.const 0.550000011920929
     f32.mul
     f32.add
    else
     local.get $5
     f32.const 0.8399999737739563
     f32.mul
     local.get $3
     f32.const 0.1599999964237213
     f32.mul
     f32.add
    end
    f32.store
    local.get $4
    i32.const 1
    i32.add
    local.set $4
    br $for-loop|0
   end
  end
 )
 (func $assembly/fmp4_mux/writeVideoTrak (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  i32.const 35044236
  i32.const 0
  i32.store8
  i32.const 35044237
  i32.const 0
  i32.store8
  i32.const 35044238
  i32.const 0
  i32.store8
  i32.const 35044239
  i32.const 0
  i32.store8
  i32.const 35044240
  i32.const 116
  i32.store8
  i32.const 35044241
  i32.const 114
  i32.store8
  i32.const 35044242
  i32.const 97
  i32.store8
  i32.const 35044243
  i32.const 107
  i32.store8
  i32.const 35044244
  i32.const 0
  i32.store8
  i32.const 35044245
  i32.const 0
  i32.store8
  i32.const 35044246
  i32.const 0
  i32.store8
  i32.const 35044247
  i32.const 0
  i32.store8
  i32.const 35044248
  i32.const 116
  i32.store8
  i32.const 35044249
  i32.const 107
  i32.store8
  i32.const 35044250
  i32.const 104
  i32.store8
  i32.const 35044251
  i32.const 100
  i32.store8
  i32.const 35044252
  i32.const 0
  i32.store8
  i32.const 35044253
  i32.const 0
  i32.store8
  i32.const 35044254
  i32.const 0
  i32.store8
  i32.const 35044255
  i32.const 7
  i32.store8
  i32.const 35044256
  i32.const 0
  i32.store8
  i32.const 35044257
  i32.const 0
  i32.store8
  i32.const 35044258
  i32.const 0
  i32.store8
  i32.const 35044259
  i32.const 0
  i32.store8
  i32.const 35044260
  i32.const 0
  i32.store8
  i32.const 35044261
  i32.const 0
  i32.store8
  i32.const 35044262
  i32.const 0
  i32.store8
  i32.const 35044263
  i32.const 0
  i32.store8
  i32.const 35044264
  i32.const 0
  i32.store8
  i32.const 35044265
  i32.const 0
  i32.store8
  i32.const 35044266
  i32.const 0
  i32.store8
  i32.const 35044267
  i32.const 1
  i32.store8
  i32.const 35044268
  i32.const 0
  i32.store8
  i32.const 35044269
  i32.const 0
  i32.store8
  i32.const 35044270
  i32.const 0
  i32.store8
  i32.const 35044271
  i32.const 0
  i32.store8
  i32.const 35044272
  i32.const 0
  i32.store8
  i32.const 35044273
  i32.const 0
  i32.store8
  i32.const 35044274
  i32.const 0
  i32.store8
  i32.const 35044275
  i32.const 0
  i32.store8
  i32.const 35044276
  i64.const 0
  i64.store align=1
  i32.const 35044284
  i32.const 0
  i32.store8
  i32.const 35044285
  i32.const 0
  i32.store8
  i32.const 35044286
  i32.const 0
  i32.store8
  i32.const 35044287
  i32.const 0
  i32.store8
  i32.const 35044288
  i32.const 0
  i32.store8
  i32.const 35044289
  i32.const 0
  i32.store8
  i32.const 35044290
  i32.const 0
  i32.store8
  i32.const 35044291
  i32.const 0
  i32.store8
  i32.const 35044292
  i32.const 0
  i32.store8
  i32.const 35044293
  i32.const 1
  i32.store8
  i32.const 35044294
  i32.const 0
  i32.store8
  i32.const 35044295
  i32.const 0
  i32.store8
  i32.const 35044296
  i32.const 0
  i32.store8
  i32.const 35044297
  i32.const 0
  i32.store8
  i32.const 35044298
  i32.const 0
  i32.store8
  i32.const 35044299
  i32.const 0
  i32.store8
  i32.const 35044300
  i32.const 0
  i32.store8
  i32.const 35044301
  i32.const 0
  i32.store8
  i32.const 35044302
  i32.const 0
  i32.store8
  i32.const 35044303
  i32.const 0
  i32.store8
  i32.const 35044304
  i32.const 0
  i32.store8
  i32.const 35044305
  i32.const 0
  i32.store8
  i32.const 35044306
  i32.const 0
  i32.store8
  i32.const 35044307
  i32.const 0
  i32.store8
  i32.const 35044308
  i32.const 0
  i32.store8
  i32.const 35044309
  i32.const 1
  i32.store8
  i32.const 35044310
  i32.const 0
  i32.store8
  i32.const 35044311
  i32.const 0
  i32.store8
  i32.const 35044312
  i32.const 0
  i32.store8
  i32.const 35044313
  i32.const 0
  i32.store8
  i32.const 35044314
  i32.const 0
  i32.store8
  i32.const 35044315
  i32.const 0
  i32.store8
  i32.const 35044316
  i32.const 0
  i32.store8
  i32.const 35044317
  i32.const 0
  i32.store8
  i32.const 35044318
  i32.const 0
  i32.store8
  i32.const 35044319
  i32.const 0
  i32.store8
  i32.const 35044320
  i32.const 0
  i32.store8
  i32.const 35044321
  i32.const 0
  i32.store8
  i32.const 35044322
  i32.const 0
  i32.store8
  i32.const 35044323
  i32.const 0
  i32.store8
  i32.const 35044324
  i32.const 64
  i32.store8
  i32.const 35044325
  i32.const 0
  i32.store8
  i32.const 35044326
  i32.const 0
  i32.store8
  i32.const 35044327
  i32.const 0
  i32.store8
  i32.const 35044328
  global.get $assembly/bitstream/SpsMetadata.width
  i32.const 16
  i32.shl
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044329
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044330
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044331
  local.get $0
  i32.store8
  i32.const 35044332
  global.get $assembly/bitstream/SpsMetadata.height
  i32.const 16
  i32.shl
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044333
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044334
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044335
  local.get $0
  i32.store8
  i32.const 35044244
  i32.const 0
  i32.store8
  i32.const 35044245
  i32.const 0
  i32.store8
  i32.const 35044246
  i32.const 0
  i32.store8
  i32.const 35044247
  i32.const 92
  i32.store8
  i32.const 35044336
  i32.const 0
  i32.store8
  i32.const 35044337
  i32.const 0
  i32.store8
  i32.const 35044338
  i32.const 0
  i32.store8
  i32.const 35044339
  i32.const 0
  i32.store8
  i32.const 35044340
  i32.const 109
  i32.store8
  i32.const 35044341
  i32.const 100
  i32.store8
  i32.const 35044342
  i32.const 105
  i32.store8
  i32.const 35044343
  i32.const 97
  i32.store8
  i32.const 35044344
  i32.const 0
  i32.store8
  i32.const 35044345
  i32.const 0
  i32.store8
  i32.const 35044346
  i32.const 0
  i32.store8
  i32.const 35044347
  i32.const 0
  i32.store8
  i32.const 35044348
  i32.const 109
  i32.store8
  i32.const 35044349
  i32.const 100
  i32.store8
  i32.const 35044350
  i32.const 104
  i32.store8
  i32.const 35044351
  i32.const 100
  i32.store8
  i32.const 35044352
  i32.const 0
  i32.store8
  i32.const 35044353
  i32.const 0
  i32.store8
  i32.const 35044354
  i32.const 0
  i32.store8
  i32.const 35044355
  i32.const 0
  i32.store8
  i32.const 35044356
  i32.const 0
  i32.store8
  i32.const 35044357
  i32.const 0
  i32.store8
  i32.const 35044358
  i32.const 0
  i32.store8
  i32.const 35044359
  i32.const 0
  i32.store8
  i32.const 35044360
  i32.const 0
  i32.store8
  i32.const 35044361
  i32.const 0
  i32.store8
  i32.const 35044362
  i32.const 0
  i32.store8
  i32.const 35044363
  i32.const 0
  i32.store8
  i32.const 35044364
  i32.const 0
  i32.store8
  i32.const 35044365
  i32.const 1
  i32.store8
  i32.const 35044366
  i32.const 95
  i32.store8
  i32.const 35044367
  i32.const 144
  i32.store8
  i32.const 35044368
  i32.const 0
  i32.store8
  i32.const 35044369
  i32.const 0
  i32.store8
  i32.const 35044370
  i32.const 0
  i32.store8
  i32.const 35044371
  i32.const 0
  i32.store8
  i32.const 35044372
  i32.const 85
  i32.store8
  i32.const 35044373
  i32.const 196
  i32.store8
  i32.const 35044374
  i32.const 0
  i32.store8
  i32.const 35044375
  i32.const 0
  i32.store8
  i32.const 35044344
  i32.const 0
  i32.store8
  i32.const 35044345
  i32.const 0
  i32.store8
  i32.const 35044346
  i32.const 0
  i32.store8
  i32.const 35044347
  i32.const 32
  i32.store8
  i32.const 35044376
  i32.const 0
  i32.store8
  i32.const 35044377
  i32.const 0
  i32.store8
  i32.const 35044378
  i32.const 0
  i32.store8
  i32.const 35044379
  i32.const 0
  i32.store8
  i32.const 35044380
  i32.const 104
  i32.store8
  i32.const 35044381
  i32.const 100
  i32.store8
  i32.const 35044382
  i32.const 108
  i32.store8
  i32.const 35044383
  i32.const 114
  i32.store8
  i32.const 35044384
  i32.const 0
  i32.store8
  i32.const 35044385
  i32.const 0
  i32.store8
  i32.const 35044386
  i32.const 0
  i32.store8
  i32.const 35044387
  i32.const 0
  i32.store8
  i32.const 35044388
  i32.const 0
  i32.store8
  i32.const 35044389
  i32.const 0
  i32.store8
  i32.const 35044390
  i32.const 0
  i32.store8
  i32.const 35044391
  i32.const 0
  i32.store8
  i32.const 35044392
  i32.const 118
  i32.store8
  i32.const 35044393
  i32.const 105
  i32.store8
  i32.const 35044394
  i32.const 100
  i32.store8
  i32.const 35044395
  i32.const 101
  i32.store8
  i32.const 35044396
  i32.const 0
  i32.const 12
  memory.fill
  i32.const 35044408
  i32.const 0
  i32.store8
  i32.const 35044376
  i32.const 0
  i32.store8
  i32.const 35044377
  i32.const 0
  i32.store8
  i32.const 35044378
  i32.const 0
  i32.store8
  i32.const 35044379
  i32.const 33
  i32.store8
  i32.const 35044409
  i32.const 0
  i32.store8
  i32.const 35044410
  i32.const 0
  i32.store8
  i32.const 35044411
  i32.const 0
  i32.store8
  i32.const 35044412
  i32.const 0
  i32.store8
  i32.const 35044413
  i32.const 109
  i32.store8
  i32.const 35044414
  i32.const 105
  i32.store8
  i32.const 35044415
  i32.const 110
  i32.store8
  i32.const 35044416
  i32.const 102
  i32.store8
  i32.const 35044417
  i32.const 0
  i32.store8
  i32.const 35044418
  i32.const 0
  i32.store8
  i32.const 35044419
  i32.const 0
  i32.store8
  i32.const 35044420
  i32.const 0
  i32.store8
  i32.const 35044421
  i32.const 118
  i32.store8
  i32.const 35044422
  i32.const 109
  i32.store8
  i32.const 35044423
  i32.const 104
  i32.store8
  i32.const 35044424
  i32.const 100
  i32.store8
  i32.const 35044425
  i32.const 0
  i32.store8
  i32.const 35044426
  i32.const 0
  i32.store8
  i32.const 35044427
  i32.const 0
  i32.store8
  i32.const 35044428
  i32.const 1
  i32.store8
  i32.const 35044429
  i64.const 0
  i64.store align=1
  i32.const 35044417
  i32.const 0
  i32.store8
  i32.const 35044418
  i32.const 0
  i32.store8
  i32.const 35044419
  i32.const 0
  i32.store8
  i32.const 35044420
  i32.const 20
  i32.store8
  i32.const 35044437
  i32.const 0
  i32.store8
  i32.const 35044438
  i32.const 0
  i32.store8
  i32.const 35044439
  i32.const 0
  i32.store8
  i32.const 35044440
  i32.const 0
  i32.store8
  i32.const 35044441
  i32.const 100
  i32.store8
  i32.const 35044442
  i32.const 105
  i32.store8
  i32.const 35044443
  i32.const 110
  i32.store8
  i32.const 35044444
  i32.const 102
  i32.store8
  i32.const 35044445
  i32.const 0
  i32.store8
  i32.const 35044446
  i32.const 0
  i32.store8
  i32.const 35044447
  i32.const 0
  i32.store8
  i32.const 35044448
  i32.const 0
  i32.store8
  i32.const 35044449
  i32.const 100
  i32.store8
  i32.const 35044450
  i32.const 114
  i32.store8
  i32.const 35044451
  i32.const 101
  i32.store8
  i32.const 35044452
  i32.const 102
  i32.store8
  i32.const 35044453
  i32.const 0
  i32.store8
  i32.const 35044454
  i32.const 0
  i32.store8
  i32.const 35044455
  i32.const 0
  i32.store8
  i32.const 35044456
  i32.const 0
  i32.store8
  i32.const 35044457
  i32.const 0
  i32.store8
  i32.const 35044458
  i32.const 0
  i32.store8
  i32.const 35044459
  i32.const 0
  i32.store8
  i32.const 35044460
  i32.const 1
  i32.store8
  i32.const 35044461
  i32.const 0
  i32.store8
  i32.const 35044462
  i32.const 0
  i32.store8
  i32.const 35044463
  i32.const 0
  i32.store8
  i32.const 35044464
  i32.const 0
  i32.store8
  i32.const 35044465
  i32.const 117
  i32.store8
  i32.const 35044466
  i32.const 114
  i32.store8
  i32.const 35044467
  i32.const 108
  i32.store8
  i32.const 35044468
  i32.const 32
  i32.store8
  i32.const 35044469
  i32.const 0
  i32.store8
  i32.const 35044470
  i32.const 0
  i32.store8
  i32.const 35044471
  i32.const 0
  i32.store8
  i32.const 35044472
  i32.const 1
  i32.store8
  i32.const 35044461
  i32.const 0
  i32.store8
  i32.const 35044462
  i32.const 0
  i32.store8
  i32.const 35044463
  i32.const 0
  i32.store8
  i32.const 35044464
  i32.const 12
  i32.store8
  i32.const 35044445
  i32.const 0
  i32.store8
  i32.const 35044446
  i32.const 0
  i32.store8
  i32.const 35044447
  i32.const 0
  i32.store8
  i32.const 35044448
  i32.const 28
  i32.store8
  i32.const 35044437
  i32.const 0
  i32.store8
  i32.const 35044438
  i32.const 0
  i32.store8
  i32.const 35044439
  i32.const 0
  i32.store8
  i32.const 35044440
  i32.const 36
  i32.store8
  i32.const 35044473
  i32.const 0
  i32.store8
  i32.const 35044474
  i32.const 0
  i32.store8
  i32.const 35044475
  i32.const 0
  i32.store8
  i32.const 35044476
  i32.const 0
  i32.store8
  i32.const 35044477
  i32.const 115
  i32.store8
  i32.const 35044478
  i32.const 116
  i32.store8
  i32.const 35044479
  i32.const 98
  i32.store8
  i32.const 35044480
  i32.const 108
  i32.store8
  i32.const 35044481
  i32.const 0
  i32.store8
  i32.const 35044482
  i32.const 0
  i32.store8
  i32.const 35044483
  i32.const 0
  i32.store8
  i32.const 35044484
  i32.const 0
  i32.store8
  i32.const 35044485
  i32.const 115
  i32.store8
  i32.const 35044486
  i32.const 116
  i32.store8
  i32.const 35044487
  i32.const 115
  i32.store8
  i32.const 35044488
  i32.const 100
  i32.store8
  i32.const 35044489
  i32.const 0
  i32.store8
  i32.const 35044490
  i32.const 0
  i32.store8
  i32.const 35044491
  i32.const 0
  i32.store8
  i32.const 35044492
  i32.const 0
  i32.store8
  i32.const 35044493
  i32.const 0
  i32.store8
  i32.const 35044494
  i32.const 0
  i32.store8
  i32.const 35044495
  i32.const 0
  i32.store8
  i32.const 35044496
  i32.const 1
  i32.store8
  i32.const 35044497
  i32.const 0
  i32.store8
  i32.const 35044498
  i32.const 0
  i32.store8
  i32.const 35044499
  i32.const 0
  i32.store8
  i32.const 35044500
  i32.const 0
  i32.store8
  i32.const 35044501
  i32.const 97
  i32.store8
  i32.const 35044502
  i32.const 118
  i32.store8
  i32.const 35044503
  i32.const 99
  i32.store8
  i32.const 35044504
  i32.const 49
  i32.store8
  i32.const 35044505
  i32.const 0
  i32.const 6
  memory.fill
  i32.const 35044511
  i32.const 0
  i32.store8
  i32.const 35044512
  i32.const 1
  i32.store8
  i32.const 35044513
  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
  v128.store align=1
  i32.const 35044529
  global.get $assembly/bitstream/SpsMetadata.width
  local.tee $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044530
  local.get $0
  i32.store8
  i32.const 35044531
  global.get $assembly/bitstream/SpsMetadata.height
  local.tee $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044532
  local.get $0
  i32.store8
  i32.const 35044533
  i32.const 0
  i32.store8
  i32.const 35044534
  i32.const 72
  i32.store8
  i32.const 35044535
  i32.const 0
  i32.store8
  i32.const 35044536
  i32.const 0
  i32.store8
  i32.const 35044537
  i32.const 0
  i32.store8
  i32.const 35044538
  i32.const 72
  i32.store8
  i32.const 35044539
  i32.const 0
  i32.store8
  i32.const 35044540
  i32.const 0
  i32.store8
  i32.const 35044541
  i32.const 0
  i32.store8
  i32.const 35044542
  i32.const 0
  i32.store8
  i32.const 35044543
  i32.const 0
  i32.store8
  i32.const 35044544
  i32.const 0
  i32.store8
  i32.const 35044545
  i32.const 0
  i32.store8
  i32.const 35044546
  i32.const 1
  i32.store8
  i32.const 35044547
  i32.const 0
  i32.const 32
  memory.fill
  i32.const 35044579
  i32.const 0
  i32.store8
  i32.const 35044580
  i32.const 24
  i32.store8
  i32.const 35044581
  i32.const 255
  i32.store8
  i32.const 35044582
  i32.const 255
  i32.store8
  i32.const 35044583
  i32.const 0
  i32.store8
  i32.const 35044584
  i32.const 0
  i32.store8
  i32.const 35044585
  i32.const 0
  i32.store8
  i32.const 35044586
  i32.const 0
  i32.store8
  i32.const 35044587
  i32.const 97
  i32.store8
  i32.const 35044588
  i32.const 118
  i32.store8
  i32.const 35044589
  i32.const 99
  i32.store8
  i32.const 35044590
  i32.const 67
  i32.store8
  i32.const 35044591
  i32.const 1
  i32.store8
  i32.const 35044592
  global.get $assembly/bitstream/SpsMetadata.profile
  i32.store8
  i32.const 35044593
  global.get $assembly/bitstream/SpsMetadata.compat
  i32.store8
  i32.const 35044594
  global.get $assembly/bitstream/SpsMetadata.level
  i32.store8
  i32.const 35044595
  i32.const 255
  i32.store8
  global.get $assembly/ts_demux/DemuxState.spsLen
  i32.const 0
  i32.gt_s
  if (result i32)
   i32.const 35044596
   i32.const 225
   i32.store8
   i32.const 35044597
   global.get $assembly/ts_demux/DemuxState.spsLen
   local.tee $0
   i32.const 8
   i32.shr_u
   i32.store8
   i32.const 35044598
   local.get $0
   i32.store8
   global.get $assembly/ts_demux/DemuxState.spsLen
   local.tee $0
   i32.const 0
   i32.le_s
   if (result i32)
    i32.const 503
   else
    i32.const 35044599
    i32.const 21270528
    local.get $0
    memory.copy
    local.get $0
    i32.const 503
    i32.add
   end
  else
   i32.const 35044596
   i32.const 224
   i32.store8
   i32.const 501
  end
  local.set $0
  i32.const 35044583
  global.get $assembly/ts_demux/DemuxState.ppsLen
  i32.const 0
  i32.gt_s
  if (result i32)
   local.get $0
   i32.const 35044096
   i32.add
   i32.const 1
   i32.store8
   local.get $0
   i32.const 1
   i32.add
   local.tee $0
   i32.const 35044096
   i32.add
   local.tee $1
   global.get $assembly/ts_demux/DemuxState.ppsLen
   local.tee $2
   i32.const 8
   i32.shr_u
   i32.store8
   local.get $1
   local.get $2
   i32.store8 offset=1
   block $assembly/arena/wCopy|inlined.1 (result i32)
    local.get $0
    i32.const 2
    i32.add
    local.tee $0
    global.get $assembly/ts_demux/DemuxState.ppsLen
    local.tee $1
    i32.const 0
    i32.le_s
    br_if $assembly/arena/wCopy|inlined.1
    drop
    local.get $0
    i32.const 35044096
    i32.add
    i32.const 21270784
    local.get $1
    memory.copy
    local.get $0
    local.get $1
    i32.add
   end
  else
   local.get $0
   i32.const 35044096
   i32.add
   i32.const 0
   i32.store8
   local.get $0
   i32.const 1
   i32.add
  end
  local.tee $0
  i32.const 487
  i32.sub
  local.tee $1
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044584
  local.get $1
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044585
  local.get $1
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044586
  local.get $1
  i32.store8
  i32.const 35044497
  local.get $0
  i32.const 401
  i32.sub
  local.tee $1
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044498
  local.get $1
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044499
  local.get $1
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044500
  local.get $1
  i32.store8
  i32.const 35044481
  local.get $0
  i32.const 385
  i32.sub
  local.tee $1
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044482
  local.get $1
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044483
  local.get $1
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044484
  local.get $1
  i32.store8
  local.get $0
  i32.const 35044096
  i32.add
  local.tee $1
  i32.const 0
  i32.store8
  local.get $1
  i32.const 0
  i32.store8 offset=1
  local.get $1
  i32.const 0
  i32.store8 offset=2
  local.get $1
  i32.const 0
  i32.store8 offset=3
  local.get $0
  i32.const 4
  i32.add
  local.tee $2
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 115
  i32.store8
  local.get $3
  i32.const 116
  i32.store8 offset=1
  local.get $3
  i32.const 116
  i32.store8 offset=2
  local.get $3
  i32.const 115
  i32.store8 offset=3
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $1
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  local.get $0
  i32.sub
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $1
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $1
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $1
  local.get $0
  i32.store8 offset=3
  local.get $2
  i32.const 35044096
  i32.add
  local.tee $0
  i32.const 0
  i32.store8
  local.get $0
  i32.const 0
  i32.store8 offset=1
  local.get $0
  i32.const 0
  i32.store8 offset=2
  local.get $0
  i32.const 0
  i32.store8 offset=3
  local.get $2
  i32.const 4
  i32.add
  local.tee $1
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 115
  i32.store8
  local.get $3
  i32.const 116
  i32.store8 offset=1
  local.get $3
  i32.const 115
  i32.store8 offset=2
  local.get $3
  i32.const 99
  i32.store8 offset=3
  local.get $1
  i32.const 4
  i32.add
  local.tee $1
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $1
  i32.const 4
  i32.add
  local.tee $1
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $0
  local.get $1
  i32.const 4
  i32.add
  local.tee $1
  local.get $2
  i32.sub
  local.tee $2
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $0
  local.get $2
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $0
  local.get $2
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $0
  local.get $2
  i32.store8 offset=3
  local.get $1
  i32.const 35044096
  i32.add
  local.tee $0
  i32.const 0
  i32.store8
  local.get $0
  i32.const 0
  i32.store8 offset=1
  local.get $0
  i32.const 0
  i32.store8 offset=2
  local.get $0
  i32.const 0
  i32.store8 offset=3
  local.get $1
  i32.const 4
  i32.add
  local.tee $2
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 115
  i32.store8
  local.get $3
  i32.const 116
  i32.store8 offset=1
  local.get $3
  i32.const 115
  i32.store8 offset=2
  local.get $3
  i32.const 122
  i32.store8 offset=3
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $0
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  local.get $1
  i32.sub
  local.tee $1
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $0
  local.get $1
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $0
  local.get $1
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $0
  local.get $1
  i32.store8 offset=3
  local.get $2
  i32.const 35044096
  i32.add
  local.tee $0
  i32.const 0
  i32.store8
  local.get $0
  i32.const 0
  i32.store8 offset=1
  local.get $0
  i32.const 0
  i32.store8 offset=2
  local.get $0
  i32.const 0
  i32.store8 offset=3
  local.get $2
  i32.const 4
  i32.add
  local.tee $1
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 115
  i32.store8
  local.get $3
  i32.const 116
  i32.store8 offset=1
  local.get $3
  i32.const 99
  i32.store8 offset=2
  local.get $3
  i32.const 111
  i32.store8 offset=3
  local.get $1
  i32.const 4
  i32.add
  local.tee $1
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $1
  i32.const 4
  i32.add
  local.tee $1
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $0
  local.get $1
  i32.const 4
  i32.add
  local.tee $1
  local.get $2
  i32.sub
  local.tee $2
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $0
  local.get $2
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $0
  local.get $2
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $0
  local.get $2
  i32.store8 offset=3
  i32.const 35044473
  local.get $1
  i32.const 377
  i32.sub
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044474
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044475
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044476
  local.get $0
  i32.store8
  i32.const 35044409
  local.get $1
  i32.const 313
  i32.sub
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044410
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044411
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044412
  local.get $0
  i32.store8
  i32.const 35044336
  local.get $1
  i32.const 240
  i32.sub
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044337
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044338
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044339
  local.get $0
  i32.store8
  i32.const 35044236
  local.get $1
  i32.const 140
  i32.sub
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044237
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044238
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044239
  local.get $0
  i32.store8
  local.get $1
 )
 (func $assembly/fmp4_mux/writeAudioTrak (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  (local $11 i32)
  (local $12 i32)
  (local $13 i32)
  (local $14 i32)
  (local $15 i32)
  (local $16 i32)
  local.get $0
  i32.const 35044096
  i32.add
  local.tee $1
  i32.const 0
  i32.store8
  local.get $1
  i32.const 0
  i32.store8 offset=1
  local.get $1
  i32.const 0
  i32.store8 offset=2
  local.get $1
  i32.const 0
  i32.store8 offset=3
  local.get $0
  i32.const 4
  i32.add
  local.tee $2
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 116
  i32.store8
  local.get $3
  i32.const 114
  i32.store8 offset=1
  local.get $3
  i32.const 97
  i32.store8 offset=2
  local.get $3
  i32.const 107
  i32.store8 offset=3
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $2
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 116
  i32.store8
  local.get $5
  i32.const 107
  i32.store8 offset=1
  local.get $5
  i32.const 104
  i32.store8 offset=2
  local.get $5
  i32.const 100
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 7
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 2
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  i64.const 0
  i64.store align=1
  local.get $4
  i32.const 8
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $4
  i32.const 2
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $4
  i32.const 2
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 1
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $4
  i32.const 2
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $4
  i32.const 2
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 1
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 1
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 64
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $3
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  local.get $2
  i32.sub
  local.tee $2
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $3
  local.get $2
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $3
  local.get $2
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $3
  local.get $2
  i32.store8 offset=3
  local.get $4
  i32.const 35044096
  i32.add
  local.tee $2
  i32.const 0
  i32.store8
  local.get $2
  i32.const 0
  i32.store8 offset=1
  local.get $2
  i32.const 0
  i32.store8 offset=2
  local.get $2
  i32.const 0
  i32.store8 offset=3
  local.get $4
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 109
  i32.store8
  local.get $5
  i32.const 100
  i32.store8 offset=1
  local.get $5
  i32.const 105
  i32.store8 offset=2
  local.get $5
  i32.const 97
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $5
  i32.const 0
  i32.store8
  local.get $5
  i32.const 0
  i32.store8 offset=1
  local.get $5
  i32.const 0
  i32.store8 offset=2
  local.get $5
  i32.const 0
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $6
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 109
  i32.store8
  local.get $7
  i32.const 100
  i32.store8 offset=1
  local.get $7
  i32.const 104
  i32.store8 offset=2
  local.get $7
  i32.const 100
  i32.store8 offset=3
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 0
  i32.store8
  local.get $7
  i32.const 0
  i32.store8 offset=1
  local.get $7
  i32.const 0
  i32.store8 offset=2
  local.get $7
  i32.const 0
  i32.store8 offset=3
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 0
  i32.store8
  local.get $7
  i32.const 0
  i32.store8 offset=1
  local.get $7
  i32.const 0
  i32.store8 offset=2
  local.get $7
  i32.const 0
  i32.store8 offset=3
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 0
  i32.store8
  local.get $7
  i32.const 0
  i32.store8 offset=1
  local.get $7
  i32.const 0
  i32.store8 offset=2
  local.get $7
  i32.const 0
  i32.store8 offset=3
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 35044096
  i32.add
  local.tee $7
  global.get $assembly/ts_demux/DemuxState.audioSampleRate
  local.tee $8
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $7
  local.get $8
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $7
  local.get $8
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $7
  local.get $8
  i32.store8 offset=3
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 0
  i32.store8
  local.get $7
  i32.const 0
  i32.store8 offset=1
  local.get $7
  i32.const 0
  i32.store8 offset=2
  local.get $7
  i32.const 0
  i32.store8 offset=3
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 85
  i32.store8
  local.get $7
  i32.const 196
  i32.store8 offset=1
  local.get $6
  i32.const 2
  i32.add
  local.tee $6
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 0
  i32.store8
  local.get $7
  i32.const 0
  i32.store8 offset=1
  local.get $5
  local.get $6
  i32.const 2
  i32.add
  local.tee $6
  local.get $3
  i32.sub
  local.tee $3
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $5
  local.get $3
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $5
  local.get $3
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $5
  local.get $3
  i32.store8 offset=3
  local.get $6
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $6
  i32.const 4
  i32.add
  local.tee $5
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 104
  i32.store8
  local.get $7
  i32.const 100
  i32.store8 offset=1
  local.get $7
  i32.const 108
  i32.store8 offset=2
  local.get $7
  i32.const 114
  i32.store8 offset=3
  local.get $5
  i32.const 4
  i32.add
  local.tee $5
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 0
  i32.store8
  local.get $7
  i32.const 0
  i32.store8 offset=1
  local.get $7
  i32.const 0
  i32.store8 offset=2
  local.get $7
  i32.const 0
  i32.store8 offset=3
  local.get $5
  i32.const 4
  i32.add
  local.tee $5
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 0
  i32.store8
  local.get $7
  i32.const 0
  i32.store8 offset=1
  local.get $7
  i32.const 0
  i32.store8 offset=2
  local.get $7
  i32.const 0
  i32.store8 offset=3
  local.get $5
  i32.const 4
  i32.add
  local.tee $5
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 115
  i32.store8
  local.get $7
  i32.const 111
  i32.store8 offset=1
  local.get $7
  i32.const 117
  i32.store8 offset=2
  local.get $7
  i32.const 110
  i32.store8 offset=3
  local.get $5
  i32.const 4
  i32.add
  local.tee $5
  i32.const 35044096
  i32.add
  i32.const 0
  i32.const 12
  memory.fill
  local.get $5
  i32.const 12
  i32.add
  local.tee $5
  i32.const 35044096
  i32.add
  i32.const 0
  i32.store8
  local.get $3
  local.get $5
  i32.const 1
  i32.add
  local.tee $5
  local.get $6
  i32.sub
  local.tee $6
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $3
  local.get $6
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $3
  local.get $6
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $3
  local.get $6
  i32.store8 offset=3
  local.get $5
  i32.const 35044096
  i32.add
  local.tee $6
  i32.const 0
  i32.store8
  local.get $6
  i32.const 0
  i32.store8 offset=1
  local.get $6
  i32.const 0
  i32.store8 offset=2
  local.get $6
  i32.const 0
  i32.store8 offset=3
  local.get $5
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 109
  i32.store8
  local.get $7
  i32.const 105
  i32.store8 offset=1
  local.get $7
  i32.const 110
  i32.store8 offset=2
  local.get $7
  i32.const 102
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 0
  i32.store8
  local.get $7
  i32.const 0
  i32.store8 offset=1
  local.get $7
  i32.const 0
  i32.store8 offset=2
  local.get $7
  i32.const 0
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $8
  i32.const 35044096
  i32.add
  local.tee $9
  i32.const 115
  i32.store8
  local.get $9
  i32.const 109
  i32.store8 offset=1
  local.get $9
  i32.const 104
  i32.store8 offset=2
  local.get $9
  i32.const 100
  i32.store8 offset=3
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  i32.const 35044096
  i32.add
  local.tee $9
  i32.const 0
  i32.store8
  local.get $9
  i32.const 0
  i32.store8 offset=1
  local.get $9
  i32.const 0
  i32.store8 offset=2
  local.get $9
  i32.const 0
  i32.store8 offset=3
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  i32.const 35044096
  i32.add
  local.tee $9
  i32.const 0
  i32.store8
  local.get $9
  i32.const 0
  i32.store8 offset=1
  local.get $9
  i32.const 0
  i32.store8 offset=2
  local.get $9
  i32.const 0
  i32.store8 offset=3
  local.get $7
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  local.get $3
  i32.sub
  local.tee $3
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $7
  local.get $3
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $7
  local.get $3
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $7
  local.get $3
  i32.store8 offset=3
  local.get $8
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $8
  i32.const 4
  i32.add
  local.tee $7
  i32.const 35044096
  i32.add
  local.tee $9
  i32.const 100
  i32.store8
  local.get $9
  i32.const 105
  i32.store8 offset=1
  local.get $9
  i32.const 110
  i32.store8 offset=2
  local.get $9
  i32.const 102
  i32.store8 offset=3
  local.get $7
  i32.const 4
  i32.add
  local.tee $7
  i32.const 35044096
  i32.add
  local.tee $9
  i32.const 0
  i32.store8
  local.get $9
  i32.const 0
  i32.store8 offset=1
  local.get $9
  i32.const 0
  i32.store8 offset=2
  local.get $9
  i32.const 0
  i32.store8 offset=3
  local.get $7
  i32.const 4
  i32.add
  local.tee $10
  i32.const 35044096
  i32.add
  local.tee $11
  i32.const 100
  i32.store8
  local.get $11
  i32.const 114
  i32.store8 offset=1
  local.get $11
  i32.const 101
  i32.store8 offset=2
  local.get $11
  i32.const 102
  i32.store8 offset=3
  local.get $10
  i32.const 4
  i32.add
  local.tee $10
  i32.const 35044096
  i32.add
  local.tee $11
  i32.const 0
  i32.store8
  local.get $11
  i32.const 0
  i32.store8 offset=1
  local.get $11
  i32.const 0
  i32.store8 offset=2
  local.get $11
  i32.const 0
  i32.store8 offset=3
  local.get $10
  i32.const 4
  i32.add
  local.tee $10
  i32.const 35044096
  i32.add
  local.tee $11
  i32.const 0
  i32.store8
  local.get $11
  i32.const 0
  i32.store8 offset=1
  local.get $11
  i32.const 0
  i32.store8 offset=2
  local.get $11
  i32.const 1
  i32.store8 offset=3
  local.get $10
  i32.const 4
  i32.add
  local.tee $10
  i32.const 35044096
  i32.add
  local.tee $11
  i32.const 0
  i32.store8
  local.get $11
  i32.const 0
  i32.store8 offset=1
  local.get $11
  i32.const 0
  i32.store8 offset=2
  local.get $11
  i32.const 0
  i32.store8 offset=3
  local.get $10
  i32.const 4
  i32.add
  local.tee $12
  i32.const 35044096
  i32.add
  local.tee $13
  i32.const 117
  i32.store8
  local.get $13
  i32.const 114
  i32.store8 offset=1
  local.get $13
  i32.const 108
  i32.store8 offset=2
  local.get $13
  i32.const 32
  i32.store8 offset=3
  local.get $12
  i32.const 4
  i32.add
  local.tee $12
  i32.const 35044096
  i32.add
  local.tee $13
  i32.const 0
  i32.store8
  local.get $13
  i32.const 0
  i32.store8 offset=1
  local.get $13
  i32.const 0
  i32.store8 offset=2
  local.get $13
  i32.const 1
  i32.store8 offset=3
  local.get $11
  local.get $12
  i32.const 4
  i32.add
  local.tee $12
  local.get $10
  i32.sub
  local.tee $10
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $11
  local.get $10
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $11
  local.get $10
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $11
  local.get $10
  i32.store8 offset=3
  local.get $9
  local.get $12
  local.get $7
  i32.sub
  local.tee $7
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $9
  local.get $7
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $9
  local.get $7
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $9
  local.get $7
  i32.store8 offset=3
  local.get $3
  local.get $12
  local.get $8
  i32.sub
  local.tee $7
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $3
  local.get $7
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $3
  local.get $7
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $3
  local.get $7
  i32.store8 offset=3
  local.get $12
  i32.const 35044096
  i32.add
  local.tee $7
  i32.const 0
  i32.store8
  local.get $7
  i32.const 0
  i32.store8 offset=1
  local.get $7
  i32.const 0
  i32.store8 offset=2
  local.get $7
  i32.const 0
  i32.store8 offset=3
  local.get $12
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $8
  i32.const 115
  i32.store8
  local.get $8
  i32.const 116
  i32.store8 offset=1
  local.get $8
  i32.const 98
  i32.store8 offset=2
  local.get $8
  i32.const 108
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $8
  i32.const 35044096
  i32.add
  local.tee $9
  i32.const 0
  i32.store8
  local.get $9
  i32.const 0
  i32.store8 offset=1
  local.get $9
  i32.const 0
  i32.store8 offset=2
  local.get $9
  i32.const 0
  i32.store8 offset=3
  local.get $8
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 115
  i32.store8
  local.get $10
  i32.const 116
  i32.store8 offset=1
  local.get $10
  i32.const 115
  i32.store8 offset=2
  local.get $10
  i32.const 100
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 0
  i32.store8
  local.get $10
  i32.const 0
  i32.store8 offset=1
  local.get $10
  i32.const 0
  i32.store8 offset=2
  local.get $10
  i32.const 0
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 0
  i32.store8
  local.get $10
  i32.const 0
  i32.store8 offset=1
  local.get $10
  i32.const 0
  i32.store8 offset=2
  local.get $10
  i32.const 1
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $10
  i32.const 35044096
  i32.add
  local.tee $11
  i32.const 0
  i32.store8
  local.get $11
  i32.const 0
  i32.store8 offset=1
  local.get $11
  i32.const 0
  i32.store8 offset=2
  local.get $11
  i32.const 0
  i32.store8 offset=3
  local.get $10
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $13
  i32.const 109
  i32.store8
  local.get $13
  i32.const 112
  i32.store8 offset=1
  local.get $13
  i32.const 52
  i32.store8 offset=2
  local.get $13
  i32.const 97
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 0
  i32.const 6
  memory.fill
  local.get $3
  i32.const 6
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $13
  i32.const 0
  i32.store8
  local.get $13
  i32.const 1
  i32.store8 offset=1
  local.get $3
  i32.const 2
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i64.const 0
  i64.store align=1
  local.get $3
  i32.const 8
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $13
  global.get $assembly/ts_demux/DemuxState.audioChannels
  local.tee $14
  i32.const 8
  i32.shr_u
  i32.store8
  local.get $13
  local.get $14
  i32.store8 offset=1
  local.get $3
  i32.const 2
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $13
  i32.const 0
  i32.store8
  local.get $13
  i32.const 16
  i32.store8 offset=1
  local.get $3
  i32.const 2
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 0
  i32.store align=1
  local.get $3
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $13
  i32.const 65535
  global.get $assembly/ts_demux/DemuxState.audioSampleRate
  local.tee $14
  local.get $14
  i32.const 65535
  i32.ge_s
  select
  i32.const 16
  i32.shl
  local.tee $14
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $13
  local.get $14
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $13
  local.get $14
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $13
  local.get $14
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $13
  i32.const 35044096
  i32.add
  local.tee $14
  i32.const 0
  i32.store8
  local.get $14
  i32.const 0
  i32.store8 offset=1
  local.get $14
  i32.const 0
  i32.store8 offset=2
  local.get $14
  i32.const 0
  i32.store8 offset=3
  local.get $13
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $15
  i32.const 101
  i32.store8
  local.get $15
  i32.const 115
  i32.store8 offset=1
  local.get $15
  i32.const 100
  i32.store8 offset=2
  local.get $15
  i32.const 115
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $15
  i32.const 0
  i32.store8
  local.get $15
  i32.const 0
  i32.store8 offset=1
  local.get $15
  i32.const 0
  i32.store8 offset=2
  local.get $15
  i32.const 0
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 3
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 25
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $15
  i32.const 0
  i32.store8
  local.get $15
  i32.const 2
  i32.store8 offset=1
  local.get $3
  i32.const 2
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 0
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 4
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 17
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 64
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 21
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $15
  i32.const 0
  i32.store8
  local.get $15
  i32.const 0
  i32.store8 offset=1
  local.get $15
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 3
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $15
  i32.const 0
  i32.store8
  local.get $15
  i32.const 1
  i32.store8 offset=1
  local.get $15
  i32.const 244
  i32.store8 offset=2
  local.get $15
  i32.const 0
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  local.tee $15
  i32.const 0
  i32.store8
  local.get $15
  i32.const 1
  i32.store8 offset=1
  local.get $15
  i32.const 244
  i32.store8 offset=2
  local.get $15
  i32.const 0
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 5
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 2
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $15
  i32.const 35044096
  i32.add
  local.tee $3
  global.get $assembly/ts_demux/DemuxState.audioProfile
  i32.const 31
  i32.and
  i32.const 11
  i32.shl
  global.get $assembly/ts_demux/DemuxState.audioFreqIdx
  i32.const 15
  i32.and
  i32.const 7
  i32.shl
  i32.or
  global.get $assembly/ts_demux/DemuxState.audioChannels
  i32.const 15
  i32.and
  i32.const 3
  i32.shl
  i32.or
  local.tee $16
  i32.const 8
  i32.shr_u
  i32.store8
  local.get $3
  local.get $16
  i32.store8 offset=1
  local.get $15
  i32.const 2
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 6
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 1
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044096
  i32.add
  i32.const 2
  i32.store8
  local.get $14
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  local.get $13
  i32.sub
  local.tee $13
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $14
  local.get $13
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $14
  local.get $13
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $14
  local.get $13
  i32.store8 offset=3
  local.get $11
  local.get $3
  local.get $10
  i32.sub
  local.tee $10
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $11
  local.get $10
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $11
  local.get $10
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $11
  local.get $10
  i32.store8 offset=3
  local.get $9
  local.get $3
  local.get $8
  i32.sub
  local.tee $8
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $9
  local.get $8
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $9
  local.get $8
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $9
  local.get $8
  i32.store8 offset=3
  local.get $3
  i32.const 35044096
  i32.add
  local.tee $8
  i32.const 0
  i32.store8
  local.get $8
  i32.const 0
  i32.store8 offset=1
  local.get $8
  i32.const 0
  i32.store8 offset=2
  local.get $8
  i32.const 0
  i32.store8 offset=3
  local.get $3
  i32.const 4
  i32.add
  local.tee $9
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 115
  i32.store8
  local.get $10
  i32.const 116
  i32.store8 offset=1
  local.get $10
  i32.const 116
  i32.store8 offset=2
  local.get $10
  i32.const 115
  i32.store8 offset=3
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 0
  i32.store8
  local.get $10
  i32.const 0
  i32.store8 offset=1
  local.get $10
  i32.const 0
  i32.store8 offset=2
  local.get $10
  i32.const 0
  i32.store8 offset=3
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 0
  i32.store8
  local.get $10
  i32.const 0
  i32.store8 offset=1
  local.get $10
  i32.const 0
  i32.store8 offset=2
  local.get $10
  i32.const 0
  i32.store8 offset=3
  local.get $8
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  local.get $3
  i32.sub
  local.tee $3
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $8
  local.get $3
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $8
  local.get $3
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $8
  local.get $3
  i32.store8 offset=3
  local.get $9
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $9
  i32.const 4
  i32.add
  local.tee $8
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 115
  i32.store8
  local.get $10
  i32.const 116
  i32.store8 offset=1
  local.get $10
  i32.const 115
  i32.store8 offset=2
  local.get $10
  i32.const 99
  i32.store8 offset=3
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 0
  i32.store8
  local.get $10
  i32.const 0
  i32.store8 offset=1
  local.get $10
  i32.const 0
  i32.store8 offset=2
  local.get $10
  i32.const 0
  i32.store8 offset=3
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 0
  i32.store8
  local.get $10
  i32.const 0
  i32.store8 offset=1
  local.get $10
  i32.const 0
  i32.store8 offset=2
  local.get $10
  i32.const 0
  i32.store8 offset=3
  local.get $3
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  local.get $9
  i32.sub
  local.tee $9
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $3
  local.get $9
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $3
  local.get $9
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $3
  local.get $9
  i32.store8 offset=3
  local.get $8
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $8
  i32.const 4
  i32.add
  local.tee $9
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 115
  i32.store8
  local.get $10
  i32.const 116
  i32.store8 offset=1
  local.get $10
  i32.const 115
  i32.store8 offset=2
  local.get $10
  i32.const 122
  i32.store8 offset=3
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 0
  i32.store8
  local.get $10
  i32.const 0
  i32.store8 offset=1
  local.get $10
  i32.const 0
  i32.store8 offset=2
  local.get $10
  i32.const 0
  i32.store8 offset=3
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 0
  i32.store8
  local.get $10
  i32.const 0
  i32.store8 offset=1
  local.get $10
  i32.const 0
  i32.store8 offset=2
  local.get $10
  i32.const 0
  i32.store8 offset=3
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 0
  i32.store8
  local.get $10
  i32.const 0
  i32.store8 offset=1
  local.get $10
  i32.const 0
  i32.store8 offset=2
  local.get $10
  i32.const 0
  i32.store8 offset=3
  local.get $3
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  local.get $8
  i32.sub
  local.tee $8
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $3
  local.get $8
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $3
  local.get $8
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $3
  local.get $8
  i32.store8 offset=3
  local.get $9
  i32.const 35044096
  i32.add
  local.tee $3
  i32.const 0
  i32.store8
  local.get $3
  i32.const 0
  i32.store8 offset=1
  local.get $3
  i32.const 0
  i32.store8 offset=2
  local.get $3
  i32.const 0
  i32.store8 offset=3
  local.get $9
  i32.const 4
  i32.add
  local.tee $8
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 115
  i32.store8
  local.get $10
  i32.const 116
  i32.store8 offset=1
  local.get $10
  i32.const 99
  i32.store8 offset=2
  local.get $10
  i32.const 111
  i32.store8 offset=3
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 0
  i32.store8
  local.get $10
  i32.const 0
  i32.store8 offset=1
  local.get $10
  i32.const 0
  i32.store8 offset=2
  local.get $10
  i32.const 0
  i32.store8 offset=3
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  i32.const 35044096
  i32.add
  local.tee $10
  i32.const 0
  i32.store8
  local.get $10
  i32.const 0
  i32.store8 offset=1
  local.get $10
  i32.const 0
  i32.store8 offset=2
  local.get $10
  i32.const 0
  i32.store8 offset=3
  local.get $3
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  local.get $9
  i32.sub
  local.tee $9
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $3
  local.get $9
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $3
  local.get $9
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $3
  local.get $9
  i32.store8 offset=3
  local.get $7
  local.get $8
  local.get $12
  i32.sub
  local.tee $3
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $7
  local.get $3
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $7
  local.get $3
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $7
  local.get $3
  i32.store8 offset=3
  local.get $6
  local.get $8
  local.get $5
  i32.sub
  local.tee $3
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $6
  local.get $3
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $6
  local.get $3
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $6
  local.get $3
  i32.store8 offset=3
  local.get $2
  local.get $8
  local.get $4
  i32.sub
  local.tee $3
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $2
  local.get $3
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $2
  local.get $3
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $2
  local.get $3
  i32.store8 offset=3
  local.get $1
  local.get $8
  local.get $0
  i32.sub
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  local.get $1
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8 offset=1
  local.get $1
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8 offset=2
  local.get $1
  local.get $0
  i32.store8 offset=3
  local.get $8
 )
 (func $assembly/bitstream/parseSpsZeroAlloc (param $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  local.get $0
  i32.const 4
  i32.lt_s
  if
   return
  end
  i32.const 21270529
  i32.load8_u
  global.set $assembly/bitstream/SpsMetadata.profile
  i32.const 21270530
  i32.load8_u
  global.set $assembly/bitstream/SpsMetadata.compat
  i32.const 21270531
  i32.load8_u
  global.set $assembly/bitstream/SpsMetadata.level
  global.get $assembly/arena/Arena.current
  i32.const 7
  i32.add
  i32.const -8
  i32.and
  local.tee $2
  i32.const 256
  local.get $0
  local.get $0
  i32.const 256
  i32.ge_s
  select
  local.tee $4
  i32.add
  local.tee $0
  i32.const 35840
  i32.gt_u
  if
   unreachable
  end
  global.get $assembly/arena/Arena.current
  local.set $5
  local.get $0
  global.set $assembly/arena/Arena.current
  i32.const 1
  local.set $0
  loop $while-continue|0
   local.get $0
   local.get $4
   i32.lt_s
   if
    local.get $0
    i32.const 2
    i32.add
    local.get $4
    i32.lt_s
    if (result i32)
     local.get $0
     i32.const 21270528
     i32.add
     i32.load8_u
    else
     i32.const 1
    end
    if (result i32)
     i32.const 1
    else
     local.get $0
     i32.const 21270529
     i32.add
     i32.load8_u
    end
    if (result i32)
     i32.const 0
    else
     local.get $0
     i32.const 21270530
     i32.add
     i32.load8_u
     i32.const 3
     i32.eq
    end
    if (result i32)
     local.get $2
     local.get $7
     i32.add
     i32.const 0
     i32.store8
     local.get $2
     local.get $7
     i32.const 1
     i32.add
     i32.add
     i32.const 0
     i32.store8
     local.get $7
     i32.const 2
     i32.add
     local.set $7
     local.get $0
     i32.const 3
     i32.add
    else
     local.get $2
     local.get $7
     i32.add
     local.get $0
     i32.const 21270528
     i32.add
     i32.load8_u
     i32.store8
     local.get $7
     i32.const 1
     i32.add
     local.set $7
     local.get $0
     i32.const 1
     i32.add
    end
    local.set $0
    br $while-continue|0
   end
  end
  local.get $7
  i32.const 4
  i32.lt_s
  if
   local.get $5
   global.set $assembly/arena/Arena.current
   return
  end
  local.get $2
  global.set $assembly/bitstream/brPtr
  local.get $7
  global.set $assembly/bitstream/brLen
  i32.const 0
  global.set $assembly/bitstream/brByteOff
  i32.const 0
  global.set $assembly/bitstream/brBitOff
  i32.const 0
  local.set $0
  loop $for-loop|0
   local.get $0
   i32.const 8
   i32.lt_s
   if
    local.get $1
    i32.const 1
    i32.shl
    local.set $1
    global.get $assembly/bitstream/brByteOff
    global.get $assembly/bitstream/brLen
    i32.lt_s
    if
     local.get $1
     global.get $assembly/bitstream/brPtr
     global.get $assembly/bitstream/brByteOff
     i32.add
     i32.load8_u
     i32.const 7
     global.get $assembly/bitstream/brBitOff
     i32.sub
     i32.shr_s
     i32.const 1
     i32.and
     i32.or
     local.set $1
    end
    global.get $assembly/bitstream/brBitOff
    i32.const 1
    i32.add
    global.set $assembly/bitstream/brBitOff
    global.get $assembly/bitstream/brBitOff
    i32.const 8
    i32.eq
    if
     i32.const 0
     global.set $assembly/bitstream/brBitOff
     global.get $assembly/bitstream/brByteOff
     i32.const 1
     i32.add
     global.set $assembly/bitstream/brByteOff
    end
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|0
   end
  end
  i32.const 0
  local.set $0
  i32.const 0
  local.set $7
  loop $for-loop|00
   local.get $7
   i32.const 8
   i32.lt_s
   if
    local.get $0
    i32.const 1
    i32.shl
    local.set $0
    global.get $assembly/bitstream/brByteOff
    global.get $assembly/bitstream/brLen
    i32.lt_s
    if
     local.get $0
     global.get $assembly/bitstream/brPtr
     global.get $assembly/bitstream/brByteOff
     i32.add
     i32.load8_u
     i32.const 7
     global.get $assembly/bitstream/brBitOff
     i32.sub
     i32.shr_s
     i32.const 1
     i32.and
     i32.or
     local.set $0
    end
    global.get $assembly/bitstream/brBitOff
    i32.const 1
    i32.add
    global.set $assembly/bitstream/brBitOff
    global.get $assembly/bitstream/brBitOff
    i32.const 8
    i32.eq
    if
     i32.const 0
     global.set $assembly/bitstream/brBitOff
     global.get $assembly/bitstream/brByteOff
     i32.const 1
     i32.add
     global.set $assembly/bitstream/brByteOff
    end
    local.get $7
    i32.const 1
    i32.add
    local.set $7
    br $for-loop|00
   end
  end
  i32.const 0
  local.set $0
  i32.const 0
  local.set $7
  loop $for-loop|01
   local.get $7
   i32.const 8
   i32.lt_s
   if
    local.get $0
    i32.const 1
    i32.shl
    local.set $0
    global.get $assembly/bitstream/brByteOff
    global.get $assembly/bitstream/brLen
    i32.lt_s
    if
     local.get $0
     global.get $assembly/bitstream/brPtr
     global.get $assembly/bitstream/brByteOff
     i32.add
     i32.load8_u
     i32.const 7
     global.get $assembly/bitstream/brBitOff
     i32.sub
     i32.shr_s
     i32.const 1
     i32.and
     i32.or
     local.set $0
    end
    global.get $assembly/bitstream/brBitOff
    i32.const 1
    i32.add
    global.set $assembly/bitstream/brBitOff
    global.get $assembly/bitstream/brBitOff
    i32.const 8
    i32.eq
    if
     i32.const 0
     global.set $assembly/bitstream/brBitOff
     global.get $assembly/bitstream/brByteOff
     i32.const 1
     i32.add
     global.set $assembly/bitstream/brByteOff
    end
    local.get $7
    i32.const 1
    i32.add
    local.set $7
    br $for-loop|01
   end
  end
  call $assembly/bitstream/brReadUE
  drop
  local.get $1
  i32.const 110
  i32.eq
  local.get $1
  i32.const 100
  i32.eq
  i32.or
  local.get $1
  i32.const 122
  i32.eq
  i32.or
  local.get $1
  i32.const 244
  i32.eq
  i32.or
  local.get $1
  i32.const 44
  i32.eq
  i32.or
  local.get $1
  i32.const 83
  i32.eq
  i32.or
  local.get $1
  i32.const 86
  i32.eq
  i32.or
  local.get $1
  i32.const 118
  i32.eq
  i32.or
  local.get $1
  i32.const 128
  i32.eq
  i32.or
  local.get $1
  i32.const 138
  i32.eq
  i32.or
  local.get $1
  i32.const 139
  i32.eq
  i32.or
  local.get $1
  i32.const 134
  i32.eq
  i32.or
  if
   call $assembly/bitstream/brReadUE
   local.tee $2
   i32.const 3
   i32.eq
   if
    i32.const 0
    local.set $1
    i32.const 0
    local.set $0
    loop $for-loop|02
     local.get $0
     i32.const 0
     i32.le_s
     if
      local.get $1
      i32.const 1
      i32.shl
      local.set $1
      global.get $assembly/bitstream/brByteOff
      global.get $assembly/bitstream/brLen
      i32.lt_s
      if
       local.get $1
       global.get $assembly/bitstream/brPtr
       global.get $assembly/bitstream/brByteOff
       i32.add
       i32.load8_u
       i32.const 7
       global.get $assembly/bitstream/brBitOff
       i32.sub
       i32.shr_s
       i32.const 1
       i32.and
       i32.or
       local.set $1
      end
      global.get $assembly/bitstream/brBitOff
      i32.const 1
      i32.add
      global.set $assembly/bitstream/brBitOff
      global.get $assembly/bitstream/brBitOff
      i32.const 8
      i32.eq
      if
       i32.const 0
       global.set $assembly/bitstream/brBitOff
       global.get $assembly/bitstream/brByteOff
       i32.const 1
       i32.add
       global.set $assembly/bitstream/brByteOff
      end
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|02
     end
    end
   end
   call $assembly/bitstream/brReadUE
   drop
   call $assembly/bitstream/brReadUE
   drop
   i32.const 0
   local.set $1
   i32.const 0
   local.set $0
   loop $for-loop|03
    local.get $0
    i32.const 0
    i32.le_s
    if
     local.get $1
     i32.const 1
     i32.shl
     local.set $1
     global.get $assembly/bitstream/brByteOff
     global.get $assembly/bitstream/brLen
     i32.lt_s
     if
      local.get $1
      global.get $assembly/bitstream/brPtr
      global.get $assembly/bitstream/brByteOff
      i32.add
      i32.load8_u
      i32.const 7
      global.get $assembly/bitstream/brBitOff
      i32.sub
      i32.shr_s
      i32.const 1
      i32.and
      i32.or
      local.set $1
     end
     global.get $assembly/bitstream/brBitOff
     i32.const 1
     i32.add
     global.set $assembly/bitstream/brBitOff
     global.get $assembly/bitstream/brBitOff
     i32.const 8
     i32.eq
     if
      i32.const 0
      global.set $assembly/bitstream/brBitOff
      global.get $assembly/bitstream/brByteOff
      i32.const 1
      i32.add
      global.set $assembly/bitstream/brByteOff
     end
     local.get $0
     i32.const 1
     i32.add
     local.set $0
     br $for-loop|03
    end
   end
   i32.const 0
   local.set $1
   i32.const 0
   local.set $0
   loop $for-loop|04
    local.get $0
    i32.const 0
    i32.le_s
    if
     local.get $1
     i32.const 1
     i32.shl
     local.set $1
     global.get $assembly/bitstream/brByteOff
     global.get $assembly/bitstream/brLen
     i32.lt_s
     if
      local.get $1
      global.get $assembly/bitstream/brPtr
      global.get $assembly/bitstream/brByteOff
      i32.add
      i32.load8_u
      i32.const 7
      global.get $assembly/bitstream/brBitOff
      i32.sub
      i32.shr_s
      i32.const 1
      i32.and
      i32.or
      local.set $1
     end
     global.get $assembly/bitstream/brBitOff
     i32.const 1
     i32.add
     global.set $assembly/bitstream/brBitOff
     global.get $assembly/bitstream/brBitOff
     i32.const 8
     i32.eq
     if
      i32.const 0
      global.set $assembly/bitstream/brBitOff
      global.get $assembly/bitstream/brByteOff
      i32.const 1
      i32.add
      global.set $assembly/bitstream/brByteOff
     end
     local.get $0
     i32.const 1
     i32.add
     local.set $0
     br $for-loop|04
    end
   end
   local.get $1
   if
    i32.const 8
    i32.const 12
    local.get $2
    i32.const 3
    i32.ne
    select
    local.set $2
    i32.const 0
    local.set $0
    loop $for-loop|1
     local.get $0
     local.get $2
     i32.lt_s
     if
      i32.const 0
      local.set $1
      i32.const 0
      local.set $7
      loop $for-loop|05
       local.get $7
       i32.const 0
       i32.le_s
       if
        local.get $1
        i32.const 1
        i32.shl
        local.set $1
        global.get $assembly/bitstream/brByteOff
        global.get $assembly/bitstream/brLen
        i32.lt_s
        if
         local.get $1
         global.get $assembly/bitstream/brPtr
         global.get $assembly/bitstream/brByteOff
         i32.add
         i32.load8_u
         i32.const 7
         global.get $assembly/bitstream/brBitOff
         i32.sub
         i32.shr_s
         i32.const 1
         i32.and
         i32.or
         local.set $1
        end
        global.get $assembly/bitstream/brBitOff
        i32.const 1
        i32.add
        global.set $assembly/bitstream/brBitOff
        global.get $assembly/bitstream/brBitOff
        i32.const 8
        i32.eq
        if
         i32.const 0
         global.set $assembly/bitstream/brBitOff
         global.get $assembly/bitstream/brByteOff
         i32.const 1
         i32.add
         global.set $assembly/bitstream/brByteOff
        end
        local.get $7
        i32.const 1
        i32.add
        local.set $7
        br $for-loop|05
       end
      end
      local.get $1
      if
       i32.const 16
       i32.const 64
       local.get $0
       i32.const 6
       i32.lt_s
       select
       local.set $4
       i32.const 8
       local.set $7
       i32.const 8
       local.set $1
       i32.const 0
       local.set $6
       loop $for-loop|2
        local.get $4
        local.get $6
        i32.gt_s
        if
         local.get $1
         if
          call $assembly/bitstream/brReadSE
          local.get $7
          i32.add
          i32.const 256
          i32.add
          i32.const 256
          i32.rem_s
          local.set $1
         end
         local.get $1
         local.get $7
         local.get $1
         select
         local.set $7
         local.get $6
         i32.const 1
         i32.add
         local.set $6
         br $for-loop|2
        end
       end
      end
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|1
     end
    end
   end
  end
  call $assembly/bitstream/brReadUE
  drop
  call $assembly/bitstream/brReadUE
  local.tee $0
  if
   local.get $0
   i32.const 1
   i32.eq
   if
    i32.const 0
    local.set $1
    i32.const 0
    local.set $0
    loop $for-loop|06
     local.get $0
     i32.const 0
     i32.le_s
     if
      local.get $1
      i32.const 1
      i32.shl
      local.set $1
      global.get $assembly/bitstream/brByteOff
      global.get $assembly/bitstream/brLen
      i32.lt_s
      if
       local.get $1
       global.get $assembly/bitstream/brPtr
       global.get $assembly/bitstream/brByteOff
       i32.add
       i32.load8_u
       i32.const 7
       global.get $assembly/bitstream/brBitOff
       i32.sub
       i32.shr_s
       i32.const 1
       i32.and
       i32.or
       local.set $1
      end
      global.get $assembly/bitstream/brBitOff
      i32.const 1
      i32.add
      global.set $assembly/bitstream/brBitOff
      global.get $assembly/bitstream/brBitOff
      i32.const 8
      i32.eq
      if
       i32.const 0
       global.set $assembly/bitstream/brBitOff
       global.get $assembly/bitstream/brByteOff
       i32.const 1
       i32.add
       global.set $assembly/bitstream/brByteOff
      end
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|06
     end
    end
    call $assembly/bitstream/brReadSE
    drop
    call $assembly/bitstream/brReadSE
    drop
    call $assembly/bitstream/brReadUE
    local.set $0
    i32.const 0
    local.set $1
    loop $for-loop|3
     local.get $0
     local.get $1
     i32.gt_s
     if
      call $assembly/bitstream/brReadSE
      drop
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|3
     end
    end
   end
  else
   call $assembly/bitstream/brReadUE
   drop
  end
  call $assembly/bitstream/brReadUE
  drop
  i32.const 0
  local.set $1
  i32.const 0
  local.set $0
  loop $for-loop|07
   local.get $0
   i32.const 0
   i32.le_s
   if
    local.get $1
    i32.const 1
    i32.shl
    local.set $1
    global.get $assembly/bitstream/brByteOff
    global.get $assembly/bitstream/brLen
    i32.lt_s
    if
     local.get $1
     global.get $assembly/bitstream/brPtr
     global.get $assembly/bitstream/brByteOff
     i32.add
     i32.load8_u
     i32.const 7
     global.get $assembly/bitstream/brBitOff
     i32.sub
     i32.shr_s
     i32.const 1
     i32.and
     i32.or
     local.set $1
    end
    global.get $assembly/bitstream/brBitOff
    i32.const 1
    i32.add
    global.set $assembly/bitstream/brBitOff
    global.get $assembly/bitstream/brBitOff
    i32.const 8
    i32.eq
    if
     i32.const 0
     global.set $assembly/bitstream/brBitOff
     global.get $assembly/bitstream/brByteOff
     i32.const 1
     i32.add
     global.set $assembly/bitstream/brByteOff
    end
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|07
   end
  end
  call $assembly/bitstream/brReadUE
  call $assembly/bitstream/brReadUE
  local.set $8
  i32.const 0
  local.set $1
  i32.const 0
  local.set $0
  loop $for-loop|08
   local.get $0
   i32.const 0
   i32.le_s
   if
    local.get $1
    i32.const 1
    i32.shl
    local.set $1
    global.get $assembly/bitstream/brByteOff
    global.get $assembly/bitstream/brLen
    i32.lt_s
    if
     local.get $1
     global.get $assembly/bitstream/brPtr
     global.get $assembly/bitstream/brByteOff
     i32.add
     i32.load8_u
     i32.const 7
     global.get $assembly/bitstream/brBitOff
     i32.sub
     i32.shr_s
     i32.const 1
     i32.and
     i32.or
     local.set $1
    end
    global.get $assembly/bitstream/brBitOff
    i32.const 1
    i32.add
    global.set $assembly/bitstream/brBitOff
    global.get $assembly/bitstream/brBitOff
    i32.const 8
    i32.eq
    if
     i32.const 0
     global.set $assembly/bitstream/brBitOff
     global.get $assembly/bitstream/brByteOff
     i32.const 1
     i32.add
     global.set $assembly/bitstream/brByteOff
    end
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|08
   end
  end
  local.get $1
  local.tee $2
  i32.eqz
  if
   i32.const 0
   local.set $1
   i32.const 0
   local.set $0
   loop $for-loop|09
    local.get $0
    i32.const 0
    i32.le_s
    if
     local.get $1
     i32.const 1
     i32.shl
     local.set $1
     global.get $assembly/bitstream/brByteOff
     global.get $assembly/bitstream/brLen
     i32.lt_s
     if
      local.get $1
      global.get $assembly/bitstream/brPtr
      global.get $assembly/bitstream/brByteOff
      i32.add
      i32.load8_u
      i32.const 7
      global.get $assembly/bitstream/brBitOff
      i32.sub
      i32.shr_s
      i32.const 1
      i32.and
      i32.or
      local.set $1
     end
     global.get $assembly/bitstream/brBitOff
     i32.const 1
     i32.add
     global.set $assembly/bitstream/brBitOff
     global.get $assembly/bitstream/brBitOff
     i32.const 8
     i32.eq
     if
      i32.const 0
      global.set $assembly/bitstream/brBitOff
      global.get $assembly/bitstream/brByteOff
      i32.const 1
      i32.add
      global.set $assembly/bitstream/brByteOff
     end
     local.get $0
     i32.const 1
     i32.add
     local.set $0
     br $for-loop|09
    end
   end
  end
  i32.const 0
  local.set $1
  i32.const 0
  local.set $0
  loop $for-loop|010
   local.get $0
   i32.const 0
   i32.le_s
   if
    local.get $1
    i32.const 1
    i32.shl
    local.set $1
    global.get $assembly/bitstream/brByteOff
    global.get $assembly/bitstream/brLen
    i32.lt_s
    if
     local.get $1
     global.get $assembly/bitstream/brPtr
     global.get $assembly/bitstream/brByteOff
     i32.add
     i32.load8_u
     i32.const 7
     global.get $assembly/bitstream/brBitOff
     i32.sub
     i32.shr_s
     i32.const 1
     i32.and
     i32.or
     local.set $1
    end
    global.get $assembly/bitstream/brBitOff
    i32.const 1
    i32.add
    global.set $assembly/bitstream/brBitOff
    global.get $assembly/bitstream/brBitOff
    i32.const 8
    i32.eq
    if
     i32.const 0
     global.set $assembly/bitstream/brBitOff
     global.get $assembly/bitstream/brByteOff
     i32.const 1
     i32.add
     global.set $assembly/bitstream/brByteOff
    end
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|010
   end
  end
  i32.const 0
  local.set $7
  i32.const 0
  local.set $6
  i32.const 0
  local.set $1
  i32.const 0
  local.set $0
  loop $for-loop|011
   local.get $0
   i32.const 0
   i32.le_s
   if
    local.get $1
    i32.const 1
    i32.shl
    local.set $1
    global.get $assembly/bitstream/brByteOff
    global.get $assembly/bitstream/brLen
    i32.lt_s
    if
     local.get $1
     global.get $assembly/bitstream/brPtr
     global.get $assembly/bitstream/brByteOff
     i32.add
     i32.load8_u
     i32.const 7
     global.get $assembly/bitstream/brBitOff
     i32.sub
     i32.shr_s
     i32.const 1
     i32.and
     i32.or
     local.set $1
    end
    global.get $assembly/bitstream/brBitOff
    i32.const 1
    i32.add
    global.set $assembly/bitstream/brBitOff
    global.get $assembly/bitstream/brBitOff
    i32.const 8
    i32.eq
    if
     i32.const 0
     global.set $assembly/bitstream/brBitOff
     global.get $assembly/bitstream/brByteOff
     i32.const 1
     i32.add
     global.set $assembly/bitstream/brByteOff
    end
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|011
   end
  end
  local.get $1
  if (result i32)
   call $assembly/bitstream/brReadUE
   local.set $7
   call $assembly/bitstream/brReadUE
   local.set $6
   call $assembly/bitstream/brReadUE
   local.set $3
   call $assembly/bitstream/brReadUE
  else
   i32.const 0
  end
  local.set $0
  i32.const 1
  i32.add
  i32.const 4
  i32.shl
  local.get $6
  local.get $7
  i32.add
  i32.const 1
  i32.shl
  i32.sub
  local.tee $1
  i32.const 7680
  i32.le_s
  local.get $1
  i32.const 0
  i32.gt_s
  i32.and
  local.get $8
  i32.const 1
  i32.add
  i32.const 2
  local.get $2
  i32.sub
  i32.mul
  i32.const 4
  i32.shl
  local.get $0
  local.get $3
  i32.add
  i32.const 1
  i32.shl
  i32.sub
  local.tee $0
  i32.const 0
  i32.gt_s
  i32.and
  local.get $0
  i32.const 4320
  i32.le_s
  i32.and
  if
   local.get $1
   global.set $assembly/bitstream/SpsMetadata.width
   local.get $0
   global.set $assembly/bitstream/SpsMetadata.height
  end
  local.get $5
  global.set $assembly/arena/Arena.current
 )
)
