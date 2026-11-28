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
 (global $assembly/ts_demux/DemuxState.curAuActive (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.curAuHasPts (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.curAuHasDts (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.curAuPts90k (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.curAuDts90k (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.collectingVideoHdr (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.videoHdrLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.videoHdrTarget (mut i32) (i32.const 9))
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
 (func $assembly/ts_demux/commitVideoPesHeader
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i64)
  (local $4 i64)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.collectingVideoHdr
  global.get $assembly/ts_demux/DemuxState.videoHdrLen
  local.set $1
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoHdrLen
  i32.const 9
  global.set $assembly/ts_demux/DemuxState.videoHdrTarget
  local.get $1
  i32.const 9
  i32.lt_s
  if
   return
  end
  i32.const 21271040
  i32.load8_u
  if (result i32)
   i32.const 1
  else
   i32.const 21271041
   i32.load8_u
  end
  if (result i32)
   i32.const 1
  else
   i32.const 21271042
   i32.load8_u
   i32.const 1
   i32.ne
  end
  if
   return
  end
  i32.const 21271047
  i32.load8_u
  local.set $0
  local.get $1
  i32.const 21271048
  i32.load8_u
  local.tee $6
  i32.const 9
  i32.add
  local.tee $2
  i32.lt_s
  if
   return
  end
  local.get $0
  i32.const 64
  i32.and
  i32.const 0
  i32.ne
  local.get $0
  i32.const 128
  i32.and
  i32.const 0
  i32.ne
  local.tee $0
  if
   local.get $6
   i32.const 5
   i32.ge_u
   local.set $0
  end
  local.get $2
  i32.const 14
  i32.ge_u
  local.get $0
  local.get $0
  select
  local.tee $7
  local.get $7
  select
  local.tee $0
  if
   local.get $6
   i32.const 10
   i32.ge_u
   local.set $0
  end
  local.get $0
  if
   local.get $2
   i32.const 19
   i32.ge_u
   local.set $0
  end
  local.get $7
  if (result i64)
   i32.const 21271049
   i64.load8_u
   i64.const 14
   i64.and
   i64.const 29
   i64.shl
   i32.const 21271050
   i64.load8_u
   i64.const 22
   i64.shl
   i64.or
   i32.const 21271051
   i64.load8_u
   i64.const 254
   i64.and
   i64.const 14
   i64.shl
   i64.or
   i32.const 21271052
   i64.load8_u
   i64.const 7
   i64.shl
   i64.or
   i32.const 21271053
   i64.load8_u
   i64.const 254
   i64.and
   i64.const 1
   i64.shr_u
   i64.or
   local.set $3
   local.get $0
   if (result i64)
    i32.const 21271054
    i64.load8_u
    i64.const 14
    i64.and
    i64.const 29
    i64.shl
    i32.const 21271055
    i64.load8_u
    i64.const 22
    i64.shl
    i64.or
    i32.const 21271056
    i64.load8_u
    i64.const 254
    i64.and
    i64.const 14
    i64.shl
    i64.or
    i32.const 21271057
    i64.load8_u
    i64.const 7
    i64.shl
    i64.or
    i32.const 21271058
    i64.load8_u
    i64.const 254
    i64.and
    i64.const 1
    i64.shr_u
    i64.or
   else
    local.get $3
   end
  else
   i64.const 0
  end
  local.set $4
  local.get $1
  local.get $2
  i32.sub
  local.tee $6
  i32.const 4
  i32.ge_s
  if (result i32)
   local.get $2
   i32.const 21271040
   i32.add
   i32.load8_u
  else
   i32.const 1
  end
  if (result i32)
   i32.const 1
  else
   local.get $2
   i32.const 21271041
   i32.add
   i32.load8_u
  end
  if (result i32)
   i32.const 0
  else
   local.get $2
   i32.const 21271042
   i32.add
   i32.load8_u
   i32.const 1
   i32.eq
  end
  if (result i32)
   i32.const 1
   local.set $5
   local.get $2
   i32.const 21271043
   i32.add
   i32.load8_u
   i32.const 31
   i32.and
  else
   local.get $6
   i32.const 5
   i32.ge_s
   if (result i32)
    local.get $2
    i32.const 21271040
    i32.add
    i32.load8_u
   else
    i32.const 1
   end
   if (result i32)
    i32.const 1
   else
    local.get $2
    i32.const 21271041
    i32.add
    i32.load8_u
   end
   if (result i32)
    i32.const 1
   else
    local.get $2
    i32.const 21271042
    i32.add
    i32.load8_u
   end
   if (result i32)
    i32.const 0
   else
    local.get $2
    i32.const 21271043
    i32.add
    i32.load8_u
    i32.const 1
    i32.eq
   end
   if (result i32)
    i32.const 1
    local.set $5
    local.get $2
    i32.const 21271044
    i32.add
    i32.load8_u
    i32.const 31
    i32.and
   else
    i32.const -1
   end
  end
  local.set $1
  global.get $assembly/ts_demux/DemuxState.videoPesLen
  i32.const 0
  i32.gt_s
  if (result i32)
   local.get $1
   i32.const 9
   i32.ne
   i32.const 0
   global.get $assembly/ts_demux/DemuxState.curAuHasPts
   local.get $7
   local.get $7
   select
   local.tee $1
   if
    local.get $3
    global.get $assembly/ts_demux/DemuxState.curAuPts90k
    i64.eq
    local.set $1
   end
   local.get $4
   global.get $assembly/ts_demux/DemuxState.curAuDts90k
   i64.eq
   local.get $1
   local.get $1
   select
   select
   i32.const 1
   local.get $5
   select
  else
   i32.const 0
  end
  i32.eqz
  if
   global.get $assembly/ts_demux/DemuxState.videoPesLen
   i32.const 0
   i32.gt_s
   if
    call $assembly/ts_demux/flushVideoPes
   end
   local.get $7
   i32.const 0
   i32.ne
   global.set $assembly/ts_demux/DemuxState.curAuHasPts
   local.get $0
   i32.const 0
   i32.ne
   global.set $assembly/ts_demux/DemuxState.curAuHasDts
   local.get $3
   global.set $assembly/ts_demux/DemuxState.curAuPts90k
   local.get $4
   global.set $assembly/ts_demux/DemuxState.curAuDts90k
  end
  i32.const 1
  global.set $assembly/ts_demux/DemuxState.curAuActive
  local.get $6
  i32.const 0
  i32.gt_s
  if
   local.get $6
   i32.const 4194304
   global.get $assembly/ts_demux/DemuxState.videoPesLen
   i32.sub
   local.tee $0
   local.get $0
   local.get $6
   i32.gt_s
   select
   local.tee $0
   i32.const 0
   i32.gt_s
   if
    global.get $assembly/ts_demux/DemuxState.videoPesLen
    i32.const 16814080
    i32.add
    local.get $2
    i32.const 21271040
    i32.add
    local.get $0
    memory.copy
    global.get $assembly/ts_demux/DemuxState.videoPesLen
    local.get $0
    i32.add
    global.set $assembly/ts_demux/DemuxState.videoPesLen
   end
  end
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
   i32.const 21287744
   i64.load
  else
   local.get $4
   if (result i64)
    i32.const 21330752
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
      i32.const 33995840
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
      i32.const 21330752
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
      i32.const 21363520
      i32.add
      local.get $8
      i32.store
      local.get $9
      i32.const 21379904
      i32.add
      local.get $4
      i32.store
      local.get $9
      i32.const 21396288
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
  i32.const 21412928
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
  i32.const 21412928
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
  (local $1 i32)
  (local $2 i32)
  (local $3 i64)
  (local $4 i64)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  block $folding-inner0
   global.get $assembly/ts_demux/DemuxState.videoPesLen
   local.tee $6
   i32.const 0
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
   local.set $3
   global.get $assembly/ts_demux/DemuxState.curAuHasPts
   if
    global.get $assembly/ts_demux/DemuxState.curAuDts90k
    global.get $assembly/ts_demux/DemuxState.curAuPts90k
    local.tee $4
    global.get $assembly/ts_demux/DemuxState.curAuHasDts
    select
    local.set $3
    local.get $4
    global.set $assembly/ts_demux/DemuxState.lastVideoPts90k
    local.get $4
    global.set $assembly/ts_demux/DemuxState.lastPts90k
   end
   global.get $assembly/ts_demux/DemuxState.lastVideoDts90k
   local.get $3
   local.get $3
   global.get $assembly/ts_demux/DemuxState.lastVideoDts90k
   i64.lt_u
   i32.const 0
   global.get $assembly/ts_demux/DemuxState.hasVideoDts
   select
   i32.const 0
   global.get $assembly/ts_demux/DemuxState.lastVideoDts90k
   local.get $3
   i64.sub
   i64.const 900000
   i64.lt_u
   select
   select
   local.tee $3
   global.set $assembly/ts_demux/DemuxState.lastVideoDts90k
   i32.const 1
   global.set $assembly/ts_demux/DemuxState.hasVideoDts
   global.get $assembly/ts_demux/DemuxState.videoMdatLen
   local.set $5
   i32.const -1
   local.set $2
   loop $while-continue|0
    local.get $1
    i32.const 2
    i32.add
    local.get $6
    i32.lt_s
    if
     local.get $1
     i32.const 16814082
     i32.add
     i32.load8_u
     local.tee $7
     i32.const 1
     i32.gt_u
     if
      local.get $1
      i32.const 3
      i32.add
      local.set $1
      br $while-continue|0
     end
     local.get $7
     if (result i32)
      i32.const 0
      i32.const 3
      local.get $1
      i32.const 16814080
      i32.add
      i32.load8_u
      if (result i32)
       i32.const 1
      else
       local.get $1
       i32.const 16814081
       i32.add
       i32.load8_u
      end
      select
     else
      i32.const 4
      i32.const 0
      local.get $1
      i32.const 3
      i32.add
      local.get $6
      i32.lt_s
      if (result i32)
       local.get $1
       i32.const 16814080
       i32.add
       i32.load8_u
      else
       i32.const 1
      end
      if (result i32)
       i32.const 1
      else
       local.get $1
       i32.const 16814081
       i32.add
       i32.load8_u
      end
      if (result i32)
       i32.const 0
      else
       local.get $1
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
      local.get $1
      local.get $2
      i32.gt_s
      local.get $2
      i32.const 0
      i32.ge_s
      i32.and
      if
       local.get $2
       i32.const 16814080
       i32.add
       local.get $1
       local.get $2
       i32.sub
       local.get $0
       call $assembly/ts_demux/handleNalUnit
       local.set $0
      end
      local.get $1
      local.get $7
      i32.add
      local.tee $1
      local.set $2
     else
      local.get $1
      i32.const 1
      i32.add
      local.set $1
     end
     br $while-continue|0
    end
   end
   local.get $2
   local.get $6
   i32.lt_s
   local.get $2
   i32.const 0
   i32.ge_s
   i32.and
   if
    local.get $2
    i32.const 16814080
    i32.add
    local.get $6
    local.get $2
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
   local.tee $1
   i32.const 0
   i32.gt_s
   if
    global.get $assembly/ts_demux/DemuxState.videoSampleCount
    local.tee $2
    i32.const 3
    i32.shl
    local.tee $6
    i32.const 21271360
    i32.add
    local.get $4
    i64.store
    local.get $6
    i32.const 21287744
    i32.add
    local.get $3
    i64.store
    local.get $2
    i32.const 2
    i32.shl
    local.tee $6
    i32.const 21304128
    i32.add
    local.get $5
    i32.store
    local.get $6
    i32.const 21312320
    i32.add
    local.get $1
    i32.store
    local.get $2
    i32.const 21328704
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
    local.get $2
    i32.const 1
    i32.add
    global.set $assembly/ts_demux/DemuxState.videoSampleCount
   end
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.videoPesLen
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.curAuActive
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.curAuHasPts
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.curAuHasDts
   return
  end
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoPesLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuActive
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasPts
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasDts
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
 (func $assembly/ts_demux/DemuxState.reset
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
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuActive
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasPts
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasDts
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.curAuPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.curAuDts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.collectingVideoHdr
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoHdrLen
  i32.const 9
  global.set $assembly/ts_demux/DemuxState.videoHdrTarget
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
     i32.const 21287752
     i32.add
     i64.load
     local.tee $4
     local.get $0
     i32.const 21287744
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
      i32.const 21320508
      i32.add
      i32.load
      local.set $0
     end
    end
    local.get $1
    i32.const 2
    i32.shl
    i32.const 21320512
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
  i32.const 35052608
  i32.const 0
  i32.store8
  i32.const 35052609
  i32.const 0
  i32.store8
  i32.const 35052610
  i32.const 0
  i32.store8
  i32.const 35052611
  i32.const 0
  i32.store8
  i32.const 35052612
  i32.const 109
  i32.store8
  i32.const 35052613
  i32.const 111
  i32.store8
  i32.const 35052614
  i32.const 111
  i32.store8
  i32.const 35052615
  i32.const 102
  i32.store8
  i32.const 35052616
  i32.const 0
  i32.store8
  i32.const 35052617
  i32.const 0
  i32.store8
  i32.const 35052618
  i32.const 0
  i32.store8
  i32.const 35052619
  i32.const 0
  i32.store8
  i32.const 35052620
  i32.const 109
  i32.store8
  i32.const 35052621
  i32.const 102
  i32.store8
  i32.const 35052622
  i32.const 104
  i32.store8
  i32.const 35052623
  i32.const 100
  i32.store8
  i32.const 35052624
  i32.const 0
  i32.store8
  i32.const 35052625
  i32.const 0
  i32.store8
  i32.const 35052626
  i32.const 0
  i32.store8
  i32.const 35052627
  i32.const 0
  i32.store8
  global.get $assembly/fmp4_mux/MuxState.seqNumber
  local.tee $0
  i32.const 1
  i32.add
  global.set $assembly/fmp4_mux/MuxState.seqNumber
  i32.const 35052628
  local.get $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35052629
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35052630
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35052631
  local.get $0
  i32.store8
  i32.const 24
  local.set $0
  i32.const 35052616
  i32.const 0
  i32.store8
  i32.const 35052617
  i32.const 0
  i32.store8
  i32.const 35052618
  i32.const 0
  i32.store8
  i32.const 35052619
  i32.const 16
  i32.store8
  i32.const -1
  local.set $7
  i32.const -1
  local.set $3
  local.get $6
  if
   i32.const 35052632
   i32.const 0
   i32.store8
   i32.const 35052633
   i32.const 0
   i32.store8
   i32.const 35052634
   i32.const 0
   i32.store8
   i32.const 35052635
   i32.const 0
   i32.store8
   i32.const 35052636
   i32.const 116
   i32.store8
   i32.const 35052637
   i32.const 114
   i32.store8
   i32.const 35052638
   i32.const 97
   i32.store8
   i32.const 35052639
   i32.const 102
   i32.store8
   i32.const 35052640
   i32.const 0
   i32.store8
   i32.const 35052641
   i32.const 0
   i32.store8
   i32.const 35052642
   i32.const 0
   i32.store8
   i32.const 35052643
   i32.const 0
   i32.store8
   i32.const 35052644
   i32.const 116
   i32.store8
   i32.const 35052645
   i32.const 102
   i32.store8
   i32.const 35052646
   i32.const 104
   i32.store8
   i32.const 35052647
   i32.const 100
   i32.store8
   i32.const 35052648
   i32.const 0
   i32.store8
   i32.const 35052649
   i32.const 2
   i32.store8
   i32.const 35052650
   i32.const 0
   i32.store8
   i32.const 35052651
   i32.const 0
   i32.store8
   i32.const 35052652
   i32.const 0
   i32.store8
   i32.const 35052653
   i32.const 0
   i32.store8
   i32.const 35052654
   i32.const 0
   i32.store8
   i32.const 35052655
   i32.const 1
   i32.store8
   i32.const 35052640
   i32.const 0
   i32.store8
   i32.const 35052641
   i32.const 0
   i32.store8
   i32.const 35052642
   i32.const 0
   i32.store8
   i32.const 35052643
   i32.const 16
   i32.store8
   i32.const 35052656
   i32.const 0
   i32.store8
   i32.const 35052657
   i32.const 0
   i32.store8
   i32.const 35052658
   i32.const 0
   i32.store8
   i32.const 35052659
   i32.const 0
   i32.store8
   i32.const 35052660
   i32.const 116
   i32.store8
   i32.const 35052661
   i32.const 102
   i32.store8
   i32.const 35052662
   i32.const 100
   i32.store8
   i32.const 35052663
   i32.const 116
   i32.store8
   i32.const 35052664
   i32.const 1
   i32.store8
   i32.const 35052665
   i32.const 0
   i32.store8
   i32.const 35052666
   i32.const 0
   i32.store8
   i32.const 35052667
   i32.const 0
   i32.store8
   i32.const 35052668
   i32.const 21287744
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
   i32.const 35052669
   local.get $0
   i32.const 16
   i32.shr_u
   i32.store8
   i32.const 35052670
   local.get $0
   i32.const 8
   i32.shr_u
   i32.store8
   i32.const 35052671
   local.get $0
   i32.store8
   i32.const 35052672
   local.get $4
   i64.const 4294967295
   i64.and
   i32.wrap_i64
   local.tee $0
   i32.const 24
   i32.shr_u
   i32.store8
   i32.const 35052673
   local.get $0
   i32.const 16
   i32.shr_u
   i32.store8
   i32.const 35052674
   local.get $0
   i32.const 8
   i32.shr_u
   i32.store8
   i32.const 35052675
   local.get $0
   i32.store8
   i32.const 35052656
   i32.const 0
   i32.store8
   i32.const 35052657
   i32.const 0
   i32.store8
   i32.const 35052658
   i32.const 0
   i32.store8
   i32.const 35052659
   i32.const 20
   i32.store8
   i32.const 35052676
   i32.const 0
   i32.store8
   i32.const 35052677
   i32.const 0
   i32.store8
   i32.const 35052678
   i32.const 0
   i32.store8
   i32.const 35052679
   i32.const 0
   i32.store8
   i32.const 35052680
   i32.const 116
   i32.store8
   i32.const 35052681
   i32.const 114
   i32.store8
   i32.const 35052682
   i32.const 117
   i32.store8
   i32.const 35052683
   i32.const 110
   i32.store8
   i32.const 35052684
   i32.const 0
   i32.store8
   i32.const 35052685
   i32.const 0
   i32.store8
   i32.const 35052686
   i32.const 15
   i32.store8
   i32.const 35052687
   i32.const 1
   i32.store8
   i32.const 35052688
   local.get $9
   i32.const 24
   i32.shr_u
   i32.store8
   i32.const 35052689
   local.get $9
   i32.const 16
   i32.shr_u
   i32.store8
   i32.const 35052690
   local.get $9
   i32.const 8
   i32.shr_u
   i32.store8
   i32.const 35052691
   local.get $9
   i32.store8
   i32.const 84
   local.set $7
   i32.const 35052692
   i32.const 0
   i32.store8
   i32.const 35052693
   i32.const 0
   i32.store8
   i32.const 35052694
   i32.const 0
   i32.store8
   i32.const 35052695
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
     i32.const 21312320
     i32.add
     i32.load
     local.set $11
     local.get $2
     i32.const 21328704
     i32.add
     i32.load8_u
     i32.const 0
     i32.ne
     local.set $12
     local.get $2
     i32.const 3
     i32.shl
     local.tee $13
     i32.const 21271360
     i32.add
     i64.load
     local.tee $4
     local.get $13
     i32.const 21287744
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
     i32.const 35052608
     i32.add
     local.tee $13
     local.get $1
     i32.const 21320512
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
     i32.const 35052608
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
     i32.const 35052608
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
     i32.const 35052608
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
   i32.const 35052676
   local.get $0
   i32.const 68
   i32.sub
   local.tee $1
   i32.const 24
   i32.shr_u
   i32.store8
   i32.const 35052677
   local.get $1
   i32.const 16
   i32.shr_u
   i32.store8
   i32.const 35052678
   local.get $1
   i32.const 8
   i32.shr_u
   i32.store8
   i32.const 35052679
   local.get $1
   i32.store8
   i32.const 35052632
   local.get $0
   i32.const 24
   i32.sub
   local.tee $1
   i32.const 24
   i32.shr_u
   i32.store8
   i32.const 35052633
   local.get $1
   i32.const 16
   i32.shr_u
   i32.store8
   i32.const 35052634
   local.get $1
   i32.const 8
   i32.shr_u
   i32.store8
   i32.const 35052635
   local.get $1
   i32.store8
  end
  local.get $5
  if
   local.get $0
   local.tee $1
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 21330752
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
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 35052608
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
   i32.const 35052608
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
     i32.const 35052608
     i32.add
     local.tee $11
     local.get $2
     i32.const 2
     i32.shl
     local.tee $12
     i32.const 21396288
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
     i32.const 35052608
     i32.add
     local.tee $11
     local.get $12
     i32.const 21379904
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
   i32.const 35052608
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
   i32.const 35052608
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
  i32.const 35052608
  local.get $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35052609
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35052610
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35052611
  local.get $0
  i32.store8
  local.get $7
  i32.const 0
  i32.ge_s
  if
   local.get $7
   i32.const 35052608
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
   i32.const 35052608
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
  i32.const 35052608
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
  i32.const 35052608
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
    i32.const 35052608
    i32.add
    i32.const 21412928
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
    i32.const 35052608
    i32.add
    i32.const 33995840
    local.get $2
    memory.copy
    local.get $0
    local.get $2
    i32.add
    local.set $0
   end
  end
  local.get $1
  i32.const 35052608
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
  i32.const 35044416
  i32.const 0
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
  i32.const 102
  i32.store8
  i32.const 35044421
  i32.const 116
  i32.store8
  i32.const 35044422
  i32.const 121
  i32.store8
  i32.const 35044423
  i32.const 112
  i32.store8
  i32.const 35044424
  i32.const 105
  i32.store8
  i32.const 35044425
  i32.const 115
  i32.store8
  i32.const 35044426
  i32.const 111
  i32.store8
  i32.const 35044427
  i32.const 53
  i32.store8
  i32.const 35044428
  i32.const 0
  i32.store8
  i32.const 35044429
  i32.const 0
  i32.store8
  i32.const 35044430
  i32.const 0
  i32.store8
  i32.const 35044431
  i32.const 1
  i32.store8
  i32.const 35044432
  i32.const 105
  i32.store8
  i32.const 35044433
  i32.const 115
  i32.store8
  i32.const 35044434
  i32.const 111
  i32.store8
  i32.const 35044435
  i32.const 53
  i32.store8
  local.get $0
  if
   i32.const 35044436
   i32.const 97
   i32.store8
   i32.const 35044437
   i32.const 118
   i32.store8
   i32.const 35044438
   i32.const 99
   i32.store8
  else
   i32.const 35044436
   i32.const 109
   i32.store8
   i32.const 35044437
   i32.const 112
   i32.store8
   i32.const 35044438
   i32.const 52
   i32.store8
  end
  i32.const 35044439
  i32.const 49
  i32.store8
  i32.const 35044416
  i32.const 0
  i32.store8
  i32.const 35044417
  i32.const 0
  i32.store8
  i32.const 35044418
  i32.const 0
  i32.store8
  i32.const 35044419
  i32.const 24
  i32.store8
  i32.const 35044440
  i32.const 0
  i32.store8
  i32.const 35044441
  i32.const 0
  i32.store8
  i32.const 35044442
  i32.const 0
  i32.store8
  i32.const 35044443
  i32.const 0
  i32.store8
  i32.const 35044444
  i32.const 109
  i32.store8
  i32.const 35044445
  i32.const 111
  i32.store8
  i32.const 35044446
  i32.const 111
  i32.store8
  i32.const 35044447
  i32.const 118
  i32.store8
  i32.const 35044448
  i32.const 0
  i32.store8
  i32.const 35044449
  i32.const 0
  i32.store8
  i32.const 35044450
  i32.const 0
  i32.store8
  i32.const 35044451
  i32.const 0
  i32.store8
  i32.const 35044452
  i32.const 109
  i32.store8
  i32.const 35044453
  i32.const 118
  i32.store8
  i32.const 35044454
  i32.const 104
  i32.store8
  i32.const 35044455
  i32.const 100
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
  i32.const 0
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
  i32.const 0
  i32.store8
  i32.const 35044466
  i32.const 0
  i32.store8
  i32.const 35044467
  i32.const 0
  i32.store8
  i32.const 35044468
  i32.const 0
  i32.store8
  i32.const 35044469
  i32.const 0
  i32.store8
  i32.const 35044470
  i32.const 3
  i32.store8
  i32.const 35044471
  i32.const 232
  i32.store8
  i32.const 35044472
  i32.const 0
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
  i32.const 1
  i32.store8
  i32.const 35044478
  i32.const 0
  i32.store8
  i32.const 35044479
  i32.const 0
  i32.store8
  i32.const 35044480
  i32.const 1
  i32.store8
  i32.const 35044481
  i32.const 0
  i32.store8
  i32.const 35044482
  i32.const 0
  i32.const 10
  memory.fill
  i32.const 35044492
  i32.const 0
  i32.store8
  i32.const 35044493
  i32.const 1
  i32.store8
  i32.const 35044494
  i32.const 0
  i32.store8
  i32.const 35044495
  i32.const 0
  i32.store8
  i32.const 35044496
  i32.const 0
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
  i32.const 0
  i32.store8
  i32.const 35044502
  i32.const 0
  i32.store8
  i32.const 35044503
  i32.const 0
  i32.store8
  i32.const 35044504
  i32.const 0
  i32.store8
  i32.const 35044505
  i32.const 0
  i32.store8
  i32.const 35044506
  i32.const 0
  i32.store8
  i32.const 35044507
  i32.const 0
  i32.store8
  i32.const 35044508
  i32.const 0
  i32.store8
  i32.const 35044509
  i32.const 1
  i32.store8
  i32.const 35044510
  i32.const 0
  i32.store8
  i32.const 35044511
  i32.const 0
  i32.store8
  i32.const 35044512
  i32.const 0
  i32.store8
  i32.const 35044513
  i32.const 0
  i32.store8
  i32.const 35044514
  i32.const 0
  i32.store8
  i32.const 35044515
  i32.const 0
  i32.store8
  i32.const 35044516
  i32.const 0
  i32.store8
  i32.const 35044517
  i32.const 0
  i32.store8
  i32.const 35044518
  i32.const 0
  i32.store8
  i32.const 35044519
  i32.const 0
  i32.store8
  i32.const 35044520
  i32.const 0
  i32.store8
  i32.const 35044521
  i32.const 0
  i32.store8
  i32.const 35044522
  i32.const 0
  i32.store8
  i32.const 35044523
  i32.const 0
  i32.store8
  i32.const 35044524
  i32.const 64
  i32.store8
  i32.const 35044525
  i32.const 0
  i32.store8
  i32.const 35044526
  i32.const 0
  i32.store8
  i32.const 35044527
  i32.const 0
  i32.store8
  i32.const 35044528
  i32.const 0
  i32.const 24
  memory.fill
  i32.const 35044552
  i32.const 0
  i32.store8
  i32.const 35044553
  i32.const 0
  i32.store8
  i32.const 35044554
  i32.const 0
  i32.store8
  i32.const 35044555
  i32.const 3
  i32.store8
  i32.const 35044448
  i32.const 0
  i32.store8
  i32.const 35044449
  i32.const 0
  i32.store8
  i32.const 35044450
  i32.const 0
  i32.store8
  i32.const 35044451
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
  i32.const 35044416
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
  i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
   i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044440
  local.get $2
  i32.const 24
  i32.sub
  local.tee $3
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044441
  local.get $3
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044442
  local.get $3
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044443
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
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuActive
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasPts
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasDts
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.curAuPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.curAuDts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.collectingVideoHdr
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoHdrLen
  i32.const 9
  global.set $assembly/ts_demux/DemuxState.videoHdrTarget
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
    local.set $5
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
    local.set $6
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
    local.tee $4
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
    local.get $4
    i32.const 1
    i32.and
    local.get $1
    local.get $3
    i32.lt_s
    i32.and
    if
     local.get $6
     if
      local.get $6
      global.get $assembly/ts_demux/DemuxState.pmtPid
      i32.eq
      global.get $assembly/ts_demux/DemuxState.pmtPid
      i32.const 0
      i32.ge_s
      i32.and
      if
       block $__inlined_func$assembly/ts_demux/parsePmt$28
        local.get $5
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
       local.set $4
       local.get $6
       global.get $assembly/ts_demux/DemuxState.videoPid
       i32.eq
       global.get $assembly/ts_demux/DemuxState.videoPid
       i32.const 0
       i32.ge_s
       i32.and
       if
        block $__inlined_func$assembly/ts_demux/processVideoPacket
         local.get $5
         if
          global.get $assembly/ts_demux/DemuxState.collectingVideoHdr
          if
           call $assembly/ts_demux/commitVideoPesHeader
          end
          i32.const 1
          global.set $assembly/ts_demux/DemuxState.collectingVideoHdr
          i32.const 0
          global.set $assembly/ts_demux/DemuxState.videoHdrLen
          i32.const 9
          global.set $assembly/ts_demux/DemuxState.videoHdrTarget
         end
         local.get $4
         i32.const 0
         i32.gt_s
         i32.const 0
         global.get $assembly/ts_demux/DemuxState.collectingVideoHdr
         select
         if
          global.get $assembly/ts_demux/DemuxState.videoHdrLen
          i32.const 9
          i32.lt_s
          if
           global.get $assembly/ts_demux/DemuxState.videoHdrLen
           i32.const 21271040
           i32.add
           local.get $1
           i32.const 36864
           i32.add
           local.get $4
           i32.const 9
           global.get $assembly/ts_demux/DemuxState.videoHdrLen
           i32.sub
           local.tee $3
           local.get $3
           local.get $4
           i32.gt_s
           select
           local.tee $3
           memory.copy
           global.get $assembly/ts_demux/DemuxState.videoHdrLen
           local.get $3
           i32.add
           global.set $assembly/ts_demux/DemuxState.videoHdrLen
           local.get $1
           local.get $3
           i32.add
           local.set $1
           local.get $4
           local.get $3
           i32.sub
           local.set $4
           global.get $assembly/ts_demux/DemuxState.videoHdrLen
           i32.const 9
           i32.ge_s
           if
            i32.const 21271040
            i32.load8_u
            if (result i32)
             i32.const 1
            else
             i32.const 21271041
             i32.load8_u
            end
            if (result i32)
             i32.const 1
            else
             i32.const 21271042
             i32.load8_u
             i32.const 1
             i32.ne
            end
            if
             i32.const 0
             global.set $assembly/ts_demux/DemuxState.collectingVideoHdr
             i32.const 0
             global.set $assembly/ts_demux/DemuxState.videoHdrLen
             br $__inlined_func$assembly/ts_demux/processVideoPacket
            end
            i32.const 21271048
            i32.load8_u
            i32.const 14
            i32.add
            local.set $3
            i32.const 21271045
            i32.load8_u
            i32.const 21271044
            i32.load8_u
            i32.const 8
            i32.shl
            i32.or
            local.tee $5
            if
             local.get $3
             local.get $5
             i32.const 6
             i32.add
             local.tee $5
             local.get $3
             local.get $5
             i32.lt_s
             select
             local.set $3
            end
            i32.const 320
            local.get $3
            local.get $3
            i32.const 320
            i32.ge_s
            select
            global.set $assembly/ts_demux/DemuxState.videoHdrTarget
           end
          end
          local.get $4
          i32.const 0
          i32.gt_s
          i32.const 0
          global.get $assembly/ts_demux/DemuxState.collectingVideoHdr
          select
          if
           local.get $4
           global.get $assembly/ts_demux/DemuxState.videoHdrTarget
           global.get $assembly/ts_demux/DemuxState.videoHdrLen
           i32.sub
           local.tee $3
           local.get $3
           local.get $4
           i32.gt_s
           select
           local.tee $3
           i32.const 0
           i32.gt_s
           if
            global.get $assembly/ts_demux/DemuxState.videoHdrLen
            i32.const 21271040
            i32.add
            local.get $1
            i32.const 36864
            i32.add
            local.get $3
            memory.copy
            global.get $assembly/ts_demux/DemuxState.videoHdrLen
            local.get $3
            i32.add
            global.set $assembly/ts_demux/DemuxState.videoHdrLen
            local.get $4
            local.get $3
            i32.sub
            local.set $4
            local.get $1
            local.get $3
            i32.add
            local.set $1
           end
          end
          global.get $assembly/ts_demux/DemuxState.videoHdrLen
          global.get $assembly/ts_demux/DemuxState.videoHdrTarget
          i32.ge_s
          i32.const 0
          global.get $assembly/ts_demux/DemuxState.collectingVideoHdr
          select
          if
           call $assembly/ts_demux/commitVideoPesHeader
          end
         end
         local.get $4
         i32.const 0
         i32.gt_s
         local.tee $3
         i32.const 0
         i32.const 0
         global.get $assembly/ts_demux/DemuxState.curAuActive
         global.get $assembly/ts_demux/DemuxState.collectingVideoHdr
         select
         select
         i32.const 0
         local.get $3
         select
         if
          local.get $4
          i32.const 4194304
          global.get $assembly/ts_demux/DemuxState.videoPesLen
          i32.sub
          local.tee $3
          local.get $3
          local.get $4
          i32.gt_s
          select
          local.tee $3
          i32.const 0
          i32.gt_s
          if
           global.get $assembly/ts_demux/DemuxState.videoPesLen
           i32.const 16814080
           i32.add
           local.get $1
           i32.const 36864
           i32.add
           local.get $3
           memory.copy
           global.get $assembly/ts_demux/DemuxState.videoPesLen
           local.get $3
           i32.add
           global.set $assembly/ts_demux/DemuxState.videoPesLen
          end
         end
        end
       else
        local.get $6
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
         local.get $5
         i32.and
         if
          call $assembly/ts_demux/flushAudioPes
         end
         global.get $assembly/ts_demux/DemuxState.audioPesLen
         local.get $4
         i32.add
         local.tee $3
         i32.const 262144
         i32.le_s
         if
          global.get $assembly/ts_demux/DemuxState.audioPesLen
          i32.const 21008384
          i32.add
          local.get $1
          i32.const 36864
          i32.add
          local.get $4
          memory.copy
          local.get $3
          global.set $assembly/ts_demux/DemuxState.audioPesLen
         end
        end
       end
      end
     else
      block $__inlined_func$assembly/ts_demux/parsePat$27
       local.get $5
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
  global.get $assembly/ts_demux/DemuxState.collectingVideoHdr
  if
   call $assembly/ts_demux/commitVideoPesHeader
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
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuActive
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasPts
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasDts
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.curAuPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.curAuDts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.collectingVideoHdr
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoHdrLen
  i32.const 9
  global.set $assembly/ts_demux/DemuxState.videoHdrTarget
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
  i32.const 51828800
  memory.fill
  i32.const 3072
  global.set $assembly/arena/Arena.current
  call $assembly/ts_demux/DemuxState.reset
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
  call $assembly/ts_demux/DemuxState.reset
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
  i32.const 21412672
 )
 (func $assembly/index/getParamOutPtr (result i32)
  i32.const 2048
 )
 (func $assembly/index/getParamInPtr (result i32)
  i32.const 1024
 )
 (func $assembly/index/getMediaSegmentPtr (result i32)
  i32.const 35052608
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
  i32.const 35044416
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
    i32.const 21412672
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
  i32.const 35044556
  i32.const 0
  i32.store8
  i32.const 35044557
  i32.const 0
  i32.store8
  i32.const 35044558
  i32.const 0
  i32.store8
  i32.const 35044559
  i32.const 0
  i32.store8
  i32.const 35044560
  i32.const 116
  i32.store8
  i32.const 35044561
  i32.const 114
  i32.store8
  i32.const 35044562
  i32.const 97
  i32.store8
  i32.const 35044563
  i32.const 107
  i32.store8
  i32.const 35044564
  i32.const 0
  i32.store8
  i32.const 35044565
  i32.const 0
  i32.store8
  i32.const 35044566
  i32.const 0
  i32.store8
  i32.const 35044567
  i32.const 0
  i32.store8
  i32.const 35044568
  i32.const 116
  i32.store8
  i32.const 35044569
  i32.const 107
  i32.store8
  i32.const 35044570
  i32.const 104
  i32.store8
  i32.const 35044571
  i32.const 100
  i32.store8
  i32.const 35044572
  i32.const 0
  i32.store8
  i32.const 35044573
  i32.const 0
  i32.store8
  i32.const 35044574
  i32.const 0
  i32.store8
  i32.const 35044575
  i32.const 7
  i32.store8
  i32.const 35044576
  i32.const 0
  i32.store8
  i32.const 35044577
  i32.const 0
  i32.store8
  i32.const 35044578
  i32.const 0
  i32.store8
  i32.const 35044579
  i32.const 0
  i32.store8
  i32.const 35044580
  i32.const 0
  i32.store8
  i32.const 35044581
  i32.const 0
  i32.store8
  i32.const 35044582
  i32.const 0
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
  i32.const 1
  i32.store8
  i32.const 35044588
  i32.const 0
  i32.store8
  i32.const 35044589
  i32.const 0
  i32.store8
  i32.const 35044590
  i32.const 0
  i32.store8
  i32.const 35044591
  i32.const 0
  i32.store8
  i32.const 35044592
  i32.const 0
  i32.store8
  i32.const 35044593
  i32.const 0
  i32.store8
  i32.const 35044594
  i32.const 0
  i32.store8
  i32.const 35044595
  i32.const 0
  i32.store8
  i32.const 35044596
  i64.const 0
  i64.store align=1
  i32.const 35044604
  i32.const 0
  i32.store8
  i32.const 35044605
  i32.const 0
  i32.store8
  i32.const 35044606
  i32.const 0
  i32.store8
  i32.const 35044607
  i32.const 0
  i32.store8
  i32.const 35044608
  i32.const 0
  i32.store8
  i32.const 35044609
  i32.const 0
  i32.store8
  i32.const 35044610
  i32.const 0
  i32.store8
  i32.const 35044611
  i32.const 0
  i32.store8
  i32.const 35044612
  i32.const 0
  i32.store8
  i32.const 35044613
  i32.const 1
  i32.store8
  i32.const 35044614
  i32.const 0
  i32.store8
  i32.const 35044615
  i32.const 0
  i32.store8
  i32.const 35044616
  i32.const 0
  i32.store8
  i32.const 35044617
  i32.const 0
  i32.store8
  i32.const 35044618
  i32.const 0
  i32.store8
  i32.const 35044619
  i32.const 0
  i32.store8
  i32.const 35044620
  i32.const 0
  i32.store8
  i32.const 35044621
  i32.const 0
  i32.store8
  i32.const 35044622
  i32.const 0
  i32.store8
  i32.const 35044623
  i32.const 0
  i32.store8
  i32.const 35044624
  i32.const 0
  i32.store8
  i32.const 35044625
  i32.const 0
  i32.store8
  i32.const 35044626
  i32.const 0
  i32.store8
  i32.const 35044627
  i32.const 0
  i32.store8
  i32.const 35044628
  i32.const 0
  i32.store8
  i32.const 35044629
  i32.const 1
  i32.store8
  i32.const 35044630
  i32.const 0
  i32.store8
  i32.const 35044631
  i32.const 0
  i32.store8
  i32.const 35044632
  i32.const 0
  i32.store8
  i32.const 35044633
  i32.const 0
  i32.store8
  i32.const 35044634
  i32.const 0
  i32.store8
  i32.const 35044635
  i32.const 0
  i32.store8
  i32.const 35044636
  i32.const 0
  i32.store8
  i32.const 35044637
  i32.const 0
  i32.store8
  i32.const 35044638
  i32.const 0
  i32.store8
  i32.const 35044639
  i32.const 0
  i32.store8
  i32.const 35044640
  i32.const 0
  i32.store8
  i32.const 35044641
  i32.const 0
  i32.store8
  i32.const 35044642
  i32.const 0
  i32.store8
  i32.const 35044643
  i32.const 0
  i32.store8
  i32.const 35044644
  i32.const 64
  i32.store8
  i32.const 35044645
  i32.const 0
  i32.store8
  i32.const 35044646
  i32.const 0
  i32.store8
  i32.const 35044647
  i32.const 0
  i32.store8
  i32.const 35044648
  global.get $assembly/bitstream/SpsMetadata.width
  i32.const 16
  i32.shl
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044649
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044650
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044651
  local.get $0
  i32.store8
  i32.const 35044652
  global.get $assembly/bitstream/SpsMetadata.height
  i32.const 16
  i32.shl
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044653
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044654
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044655
  local.get $0
  i32.store8
  i32.const 35044564
  i32.const 0
  i32.store8
  i32.const 35044565
  i32.const 0
  i32.store8
  i32.const 35044566
  i32.const 0
  i32.store8
  i32.const 35044567
  i32.const 92
  i32.store8
  i32.const 35044656
  i32.const 0
  i32.store8
  i32.const 35044657
  i32.const 0
  i32.store8
  i32.const 35044658
  i32.const 0
  i32.store8
  i32.const 35044659
  i32.const 0
  i32.store8
  i32.const 35044660
  i32.const 109
  i32.store8
  i32.const 35044661
  i32.const 100
  i32.store8
  i32.const 35044662
  i32.const 105
  i32.store8
  i32.const 35044663
  i32.const 97
  i32.store8
  i32.const 35044664
  i32.const 0
  i32.store8
  i32.const 35044665
  i32.const 0
  i32.store8
  i32.const 35044666
  i32.const 0
  i32.store8
  i32.const 35044667
  i32.const 0
  i32.store8
  i32.const 35044668
  i32.const 109
  i32.store8
  i32.const 35044669
  i32.const 100
  i32.store8
  i32.const 35044670
  i32.const 104
  i32.store8
  i32.const 35044671
  i32.const 100
  i32.store8
  i32.const 35044672
  i32.const 0
  i32.store8
  i32.const 35044673
  i32.const 0
  i32.store8
  i32.const 35044674
  i32.const 0
  i32.store8
  i32.const 35044675
  i32.const 0
  i32.store8
  i32.const 35044676
  i32.const 0
  i32.store8
  i32.const 35044677
  i32.const 0
  i32.store8
  i32.const 35044678
  i32.const 0
  i32.store8
  i32.const 35044679
  i32.const 0
  i32.store8
  i32.const 35044680
  i32.const 0
  i32.store8
  i32.const 35044681
  i32.const 0
  i32.store8
  i32.const 35044682
  i32.const 0
  i32.store8
  i32.const 35044683
  i32.const 0
  i32.store8
  i32.const 35044684
  i32.const 0
  i32.store8
  i32.const 35044685
  i32.const 1
  i32.store8
  i32.const 35044686
  i32.const 95
  i32.store8
  i32.const 35044687
  i32.const 144
  i32.store8
  i32.const 35044688
  i32.const 0
  i32.store8
  i32.const 35044689
  i32.const 0
  i32.store8
  i32.const 35044690
  i32.const 0
  i32.store8
  i32.const 35044691
  i32.const 0
  i32.store8
  i32.const 35044692
  i32.const 85
  i32.store8
  i32.const 35044693
  i32.const 196
  i32.store8
  i32.const 35044694
  i32.const 0
  i32.store8
  i32.const 35044695
  i32.const 0
  i32.store8
  i32.const 35044664
  i32.const 0
  i32.store8
  i32.const 35044665
  i32.const 0
  i32.store8
  i32.const 35044666
  i32.const 0
  i32.store8
  i32.const 35044667
  i32.const 32
  i32.store8
  i32.const 35044696
  i32.const 0
  i32.store8
  i32.const 35044697
  i32.const 0
  i32.store8
  i32.const 35044698
  i32.const 0
  i32.store8
  i32.const 35044699
  i32.const 0
  i32.store8
  i32.const 35044700
  i32.const 104
  i32.store8
  i32.const 35044701
  i32.const 100
  i32.store8
  i32.const 35044702
  i32.const 108
  i32.store8
  i32.const 35044703
  i32.const 114
  i32.store8
  i32.const 35044704
  i32.const 0
  i32.store8
  i32.const 35044705
  i32.const 0
  i32.store8
  i32.const 35044706
  i32.const 0
  i32.store8
  i32.const 35044707
  i32.const 0
  i32.store8
  i32.const 35044708
  i32.const 0
  i32.store8
  i32.const 35044709
  i32.const 0
  i32.store8
  i32.const 35044710
  i32.const 0
  i32.store8
  i32.const 35044711
  i32.const 0
  i32.store8
  i32.const 35044712
  i32.const 118
  i32.store8
  i32.const 35044713
  i32.const 105
  i32.store8
  i32.const 35044714
  i32.const 100
  i32.store8
  i32.const 35044715
  i32.const 101
  i32.store8
  i32.const 35044716
  i32.const 0
  i32.const 12
  memory.fill
  i32.const 35044728
  i32.const 0
  i32.store8
  i32.const 35044696
  i32.const 0
  i32.store8
  i32.const 35044697
  i32.const 0
  i32.store8
  i32.const 35044698
  i32.const 0
  i32.store8
  i32.const 35044699
  i32.const 33
  i32.store8
  i32.const 35044729
  i32.const 0
  i32.store8
  i32.const 35044730
  i32.const 0
  i32.store8
  i32.const 35044731
  i32.const 0
  i32.store8
  i32.const 35044732
  i32.const 0
  i32.store8
  i32.const 35044733
  i32.const 109
  i32.store8
  i32.const 35044734
  i32.const 105
  i32.store8
  i32.const 35044735
  i32.const 110
  i32.store8
  i32.const 35044736
  i32.const 102
  i32.store8
  i32.const 35044737
  i32.const 0
  i32.store8
  i32.const 35044738
  i32.const 0
  i32.store8
  i32.const 35044739
  i32.const 0
  i32.store8
  i32.const 35044740
  i32.const 0
  i32.store8
  i32.const 35044741
  i32.const 118
  i32.store8
  i32.const 35044742
  i32.const 109
  i32.store8
  i32.const 35044743
  i32.const 104
  i32.store8
  i32.const 35044744
  i32.const 100
  i32.store8
  i32.const 35044745
  i32.const 0
  i32.store8
  i32.const 35044746
  i32.const 0
  i32.store8
  i32.const 35044747
  i32.const 0
  i32.store8
  i32.const 35044748
  i32.const 1
  i32.store8
  i32.const 35044749
  i64.const 0
  i64.store align=1
  i32.const 35044737
  i32.const 0
  i32.store8
  i32.const 35044738
  i32.const 0
  i32.store8
  i32.const 35044739
  i32.const 0
  i32.store8
  i32.const 35044740
  i32.const 20
  i32.store8
  i32.const 35044757
  i32.const 0
  i32.store8
  i32.const 35044758
  i32.const 0
  i32.store8
  i32.const 35044759
  i32.const 0
  i32.store8
  i32.const 35044760
  i32.const 0
  i32.store8
  i32.const 35044761
  i32.const 100
  i32.store8
  i32.const 35044762
  i32.const 105
  i32.store8
  i32.const 35044763
  i32.const 110
  i32.store8
  i32.const 35044764
  i32.const 102
  i32.store8
  i32.const 35044765
  i32.const 0
  i32.store8
  i32.const 35044766
  i32.const 0
  i32.store8
  i32.const 35044767
  i32.const 0
  i32.store8
  i32.const 35044768
  i32.const 0
  i32.store8
  i32.const 35044769
  i32.const 100
  i32.store8
  i32.const 35044770
  i32.const 114
  i32.store8
  i32.const 35044771
  i32.const 101
  i32.store8
  i32.const 35044772
  i32.const 102
  i32.store8
  i32.const 35044773
  i32.const 0
  i32.store8
  i32.const 35044774
  i32.const 0
  i32.store8
  i32.const 35044775
  i32.const 0
  i32.store8
  i32.const 35044776
  i32.const 0
  i32.store8
  i32.const 35044777
  i32.const 0
  i32.store8
  i32.const 35044778
  i32.const 0
  i32.store8
  i32.const 35044779
  i32.const 0
  i32.store8
  i32.const 35044780
  i32.const 1
  i32.store8
  i32.const 35044781
  i32.const 0
  i32.store8
  i32.const 35044782
  i32.const 0
  i32.store8
  i32.const 35044783
  i32.const 0
  i32.store8
  i32.const 35044784
  i32.const 0
  i32.store8
  i32.const 35044785
  i32.const 117
  i32.store8
  i32.const 35044786
  i32.const 114
  i32.store8
  i32.const 35044787
  i32.const 108
  i32.store8
  i32.const 35044788
  i32.const 32
  i32.store8
  i32.const 35044789
  i32.const 0
  i32.store8
  i32.const 35044790
  i32.const 0
  i32.store8
  i32.const 35044791
  i32.const 0
  i32.store8
  i32.const 35044792
  i32.const 1
  i32.store8
  i32.const 35044781
  i32.const 0
  i32.store8
  i32.const 35044782
  i32.const 0
  i32.store8
  i32.const 35044783
  i32.const 0
  i32.store8
  i32.const 35044784
  i32.const 12
  i32.store8
  i32.const 35044765
  i32.const 0
  i32.store8
  i32.const 35044766
  i32.const 0
  i32.store8
  i32.const 35044767
  i32.const 0
  i32.store8
  i32.const 35044768
  i32.const 28
  i32.store8
  i32.const 35044757
  i32.const 0
  i32.store8
  i32.const 35044758
  i32.const 0
  i32.store8
  i32.const 35044759
  i32.const 0
  i32.store8
  i32.const 35044760
  i32.const 36
  i32.store8
  i32.const 35044793
  i32.const 0
  i32.store8
  i32.const 35044794
  i32.const 0
  i32.store8
  i32.const 35044795
  i32.const 0
  i32.store8
  i32.const 35044796
  i32.const 0
  i32.store8
  i32.const 35044797
  i32.const 115
  i32.store8
  i32.const 35044798
  i32.const 116
  i32.store8
  i32.const 35044799
  i32.const 98
  i32.store8
  i32.const 35044800
  i32.const 108
  i32.store8
  i32.const 35044801
  i32.const 0
  i32.store8
  i32.const 35044802
  i32.const 0
  i32.store8
  i32.const 35044803
  i32.const 0
  i32.store8
  i32.const 35044804
  i32.const 0
  i32.store8
  i32.const 35044805
  i32.const 115
  i32.store8
  i32.const 35044806
  i32.const 116
  i32.store8
  i32.const 35044807
  i32.const 115
  i32.store8
  i32.const 35044808
  i32.const 100
  i32.store8
  i32.const 35044809
  i32.const 0
  i32.store8
  i32.const 35044810
  i32.const 0
  i32.store8
  i32.const 35044811
  i32.const 0
  i32.store8
  i32.const 35044812
  i32.const 0
  i32.store8
  i32.const 35044813
  i32.const 0
  i32.store8
  i32.const 35044814
  i32.const 0
  i32.store8
  i32.const 35044815
  i32.const 0
  i32.store8
  i32.const 35044816
  i32.const 1
  i32.store8
  i32.const 35044817
  i32.const 0
  i32.store8
  i32.const 35044818
  i32.const 0
  i32.store8
  i32.const 35044819
  i32.const 0
  i32.store8
  i32.const 35044820
  i32.const 0
  i32.store8
  i32.const 35044821
  i32.const 97
  i32.store8
  i32.const 35044822
  i32.const 118
  i32.store8
  i32.const 35044823
  i32.const 99
  i32.store8
  i32.const 35044824
  i32.const 49
  i32.store8
  i32.const 35044825
  i32.const 0
  i32.const 6
  memory.fill
  i32.const 35044831
  i32.const 0
  i32.store8
  i32.const 35044832
  i32.const 1
  i32.store8
  i32.const 35044833
  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
  v128.store align=1
  i32.const 35044849
  global.get $assembly/bitstream/SpsMetadata.width
  local.tee $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044850
  local.get $0
  i32.store8
  i32.const 35044851
  global.get $assembly/bitstream/SpsMetadata.height
  local.tee $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044852
  local.get $0
  i32.store8
  i32.const 35044853
  i32.const 0
  i32.store8
  i32.const 35044854
  i32.const 72
  i32.store8
  i32.const 35044855
  i32.const 0
  i32.store8
  i32.const 35044856
  i32.const 0
  i32.store8
  i32.const 35044857
  i32.const 0
  i32.store8
  i32.const 35044858
  i32.const 72
  i32.store8
  i32.const 35044859
  i32.const 0
  i32.store8
  i32.const 35044860
  i32.const 0
  i32.store8
  i32.const 35044861
  i32.const 0
  i32.store8
  i32.const 35044862
  i32.const 0
  i32.store8
  i32.const 35044863
  i32.const 0
  i32.store8
  i32.const 35044864
  i32.const 0
  i32.store8
  i32.const 35044865
  i32.const 0
  i32.store8
  i32.const 35044866
  i32.const 1
  i32.store8
  i32.const 35044867
  i32.const 0
  i32.const 32
  memory.fill
  i32.const 35044899
  i32.const 0
  i32.store8
  i32.const 35044900
  i32.const 24
  i32.store8
  i32.const 35044901
  i32.const 255
  i32.store8
  i32.const 35044902
  i32.const 255
  i32.store8
  i32.const 35044903
  i32.const 0
  i32.store8
  i32.const 35044904
  i32.const 0
  i32.store8
  i32.const 35044905
  i32.const 0
  i32.store8
  i32.const 35044906
  i32.const 0
  i32.store8
  i32.const 35044907
  i32.const 97
  i32.store8
  i32.const 35044908
  i32.const 118
  i32.store8
  i32.const 35044909
  i32.const 99
  i32.store8
  i32.const 35044910
  i32.const 67
  i32.store8
  i32.const 35044911
  i32.const 1
  i32.store8
  i32.const 35044912
  global.get $assembly/bitstream/SpsMetadata.profile
  i32.store8
  i32.const 35044913
  global.get $assembly/bitstream/SpsMetadata.compat
  i32.store8
  i32.const 35044914
  global.get $assembly/bitstream/SpsMetadata.level
  i32.store8
  i32.const 35044915
  i32.const 255
  i32.store8
  global.get $assembly/ts_demux/DemuxState.spsLen
  i32.const 0
  i32.gt_s
  if (result i32)
   i32.const 35044916
   i32.const 225
   i32.store8
   i32.const 35044917
   global.get $assembly/ts_demux/DemuxState.spsLen
   local.tee $0
   i32.const 8
   i32.shr_u
   i32.store8
   i32.const 35044918
   local.get $0
   i32.store8
   global.get $assembly/ts_demux/DemuxState.spsLen
   local.tee $0
   i32.const 0
   i32.le_s
   if (result i32)
    i32.const 503
   else
    i32.const 35044919
    i32.const 21270528
    local.get $0
    memory.copy
    local.get $0
    i32.const 503
    i32.add
   end
  else
   i32.const 35044916
   i32.const 224
   i32.store8
   i32.const 501
  end
  local.set $0
  i32.const 35044903
  global.get $assembly/ts_demux/DemuxState.ppsLen
  i32.const 0
  i32.gt_s
  if (result i32)
   local.get $0
   i32.const 35044416
   i32.add
   i32.const 1
   i32.store8
   local.get $0
   i32.const 1
   i32.add
   local.tee $0
   i32.const 35044416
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
    i32.const 35044416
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
   i32.const 35044416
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
  i32.const 35044904
  local.get $1
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044905
  local.get $1
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044906
  local.get $1
  i32.store8
  i32.const 35044817
  local.get $0
  i32.const 401
  i32.sub
  local.tee $1
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044818
  local.get $1
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044819
  local.get $1
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044820
  local.get $1
  i32.store8
  i32.const 35044801
  local.get $0
  i32.const 385
  i32.sub
  local.tee $1
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044802
  local.get $1
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044803
  local.get $1
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044804
  local.get $1
  i32.store8
  local.get $0
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044793
  local.get $1
  i32.const 377
  i32.sub
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044794
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044795
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044796
  local.get $0
  i32.store8
  i32.const 35044729
  local.get $1
  i32.const 313
  i32.sub
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044730
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044731
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044732
  local.get $0
  i32.store8
  i32.const 35044656
  local.get $1
  i32.const 240
  i32.sub
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044657
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044658
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044659
  local.get $0
  i32.store8
  i32.const 35044556
  local.get $1
  i32.const 140
  i32.sub
  local.tee $0
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 35044557
  local.get $0
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 35044558
  local.get $0
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 35044559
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
  i32.add
  i64.const 0
  i64.store align=1
  local.get $4
  i32.const 8
  i32.add
  local.tee $4
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
  i32.add
  i32.const 0
  i32.const 12
  memory.fill
  local.get $5
  i32.const 12
  i32.add
  local.tee $5
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
  i32.add
  i32.const 0
  i32.const 6
  memory.fill
  local.get $3
  i32.const 6
  i32.add
  local.tee $3
  i32.const 35044416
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
  i32.const 35044416
  i32.add
  i64.const 0
  i64.store align=1
  local.get $3
  i32.const 8
  i32.add
  local.tee $3
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
  i32.add
  i32.const 0
  i32.store align=1
  local.get $3
  i32.const 4
  i32.add
  local.tee $3
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
  i32.add
  i32.const 3
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044416
  i32.add
  i32.const 25
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044416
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
  i32.const 35044416
  i32.add
  i32.const 0
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044416
  i32.add
  i32.const 4
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044416
  i32.add
  i32.const 17
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044416
  i32.add
  i32.const 64
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044416
  i32.add
  i32.const 21
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
  i32.add
  i32.const 5
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044416
  i32.add
  i32.const 2
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $15
  i32.const 35044416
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
  i32.const 35044416
  i32.add
  i32.const 6
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044416
  i32.add
  i32.const 1
  i32.store8
  local.get $3
  i32.const 1
  i32.add
  local.tee $3
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
  i32.const 35044416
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
