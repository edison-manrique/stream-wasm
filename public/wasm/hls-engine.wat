(module
 (type $0 (func (result i32)))
 (type $1 (func))
 (type $2 (func (param i32)))
 (type $3 (func (param i32 i32 i32)))
 (type $4 (func (param i32 i32)))
 (type $5 (func (param i32) (result i32)))
 (type $6 (func (param i32 i32 i32) (result i32)))
 (type $7 (func (param i32 i32 i32 i64 i32) (result i32)))
 (type $8 (func (param i32 i32 i32 i64 i32 i32) (result i32)))
 (type $9 (func (param i32 i32 i32 i32 i32)))
 (type $10 (func (param i32 i32) (result i32)))
 (type $11 (func (param i32 f64) (result f64)))
 (global $assembly/bitstream/brBitOff (mut i32) (i32.const 0))
 (global $assembly/bitstream/brByteOff (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.ptsWrapEpoch (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.errorFlags (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.videoPesLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.videoHdrLen (mut i32) (i32.const 0))
 (global $assembly/bitstream/brLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.lastRawPts90k (mut i64) (i64.const 0))
 (global $assembly/bitstream/brPtr (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.psiLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.curAuNalStart (mut i32) (i32.const -1))
 (global $assembly/arena/Arena.current (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.audioPesLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.expectedAudioSamples (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.videoMdatLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.curAuHasPts (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.collectingVideoHdr (mut i32) (i32.const 0))
 (global $assembly/fmp4_mux/MuxState.initHasVideo (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.curAuActive (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.curAuHasAnyNal (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.audioSampleCount (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.curAuHasVcl (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.curAuHasDts (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.auNalCount (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.auNalOverflowed (mut i32) (i32.const 0))
 (global $assembly/fmp4_mux/MuxState.initHasAudio (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.lastPts90k (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.hasPtsEpoch (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.audioMdatLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.auScanPos (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.auLastRecordedEnd (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.spsLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.ppsLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.videoSampleCount (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.pendingPesUsed (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.videoHdrTarget (mut i32) (i32.const 9))
 (global $assembly/fmp4_mux/MuxState.mediaLen (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.audioSampleRate (mut i32) (i32.const 48000))
 (global $assembly/ts_demux/DemuxState.lastVideoCc (mut i32) (i32.const -1))
 (global $assembly/ts_demux/DemuxState.lastAudioCc (mut i32) (i32.const -1))
 (global $assembly/ts_demux/DemuxState.psiTarget (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.psiPid (mut i32) (i32.const -1))
 (global $assembly/ts_demux/DemuxState.adtsCarryLen (mut i32) (i32.const 0))
 (global $assembly/fmp4_mux/MuxState.mediaOffset (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.videoPid (mut i32) (i32.const -1))
 (global $assembly/ts_demux/DemuxState.audioPid (mut i32) (i32.const -1))
 (global $assembly/ts_demux/DemuxState.audioChannels (mut i32) (i32.const 2))
 (global $assembly/ts_demux/DemuxState.initDirty (mut i32) (i32.const 1))
 (global $assembly/ts_demux/DemuxState.lastVideoDts90k (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.firstAudioTimeSamples (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.curAuPts90k (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.curAuDts90k (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.pendingPesHasPts (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.pendingPesHasDts (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.pendingPesPts90k (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.pendingPesDts90k (mut i64) (i64.const 0))
 (global $assembly/ts_demux/DemuxState.sawAudInSegment (mut i32) (i32.const 0))
 (global $assembly/fmp4_mux/MuxState.trackAdded (mut i32) (i32.const 0))
 (global $assembly/bitstream/SpsMetadata.width (mut i32) (i32.const 1280))
 (global $assembly/bitstream/SpsMetadata.height (mut i32) (i32.const 720))
 (global $assembly/ts_demux/DemuxState.pmtPid (mut i32) (i32.const -1))
 (global $assembly/ts_demux/DemuxState.audioProfile (mut i32) (i32.const 2))
 (global $assembly/ts_demux/DemuxState.hasAudioClock (mut i32) (i32.const 0))
 (global $assembly/bitstream/SpsMetadata.profile (mut i32) (i32.const 66))
 (global $assembly/bitstream/SpsMetadata.compat (mut i32) (i32.const 224))
 (global $assembly/bitstream/SpsMetadata.level (mut i32) (i32.const 30))
 (global $assembly/ts_demux/DemuxState.pmtVersion (mut i32) (i32.const -1))
 (global $assembly/ts_demux/DemuxState.audioFreqIdx (mut i32) (i32.const 3))
 (global $assembly/ts_demux/DemuxState.processedPackets (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.keyframeCount (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.hasVideoDts (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.lastVideoDur (mut i32) (i32.const 3000))
 (global $assembly/ts_demux/DemuxState.expectedAudioPts90k (mut i64) (i64.const 0))
 (global $assembly/fmp4_mux/MuxState.seqNumber (mut i32) (i32.const 1))
 (global $assembly/fmp4_mux/MuxState.initLen (mut i32) (i32.const 0))
 (global $assembly/fmp4_mux/MuxState.initBuilt (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.patVersion (mut i32) (i32.const -1))
 (global $assembly/ts_demux/DemuxState.hasAudioConfig (mut i32) (i32.const 0))
 (global $assembly/ts_demux/DemuxState.lastVideoPts90k (mut i64) (i64.const 0))
 (global $~argumentsLength (mut i32) (i32.const 0))
 (memory $0 604 604)
 (data $1 (i32.const 39256128) "com.apple.streaming.transportStreamTimestamp")
 (export "getParamInPtr" (func $assembly/index/getParamInPtr))
 (export "getParamOutPtr" (func $assembly/index/getParamOutPtr))
 (export "getInputPtr" (func $assembly/index/getInputPtr))
 (export "getMaxInputSize" (func $assembly/index/getMaxInputSize))
 (export "getSpectrumInPtr" (func $assembly/index/getSpectrumInPtr))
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
  local.tee $3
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
   block $__inlined_func$assembly/ts_demux/memBytesEqual$28 (result i32)
    i32.const 0
    i32.const 256
    local.get $1
    local.get $1
    i32.const 256
    i32.ge_s
    select
    local.tee $4
    global.get $assembly/ts_demux/DemuxState.spsLen
    local.tee $5
    i32.ne
    br_if $__inlined_func$assembly/ts_demux/memBytesEqual$28
    drop
    i32.const 0
    local.set $1
    loop $while-continue|01
     local.get $1
     i32.const 8
     i32.add
     local.tee $3
     local.get $5
     i32.le_s
     if
      i32.const 0
      local.get $1
      i32.const 21270528
      i32.add
      i64.load
      local.get $0
      local.get $1
      i32.add
      i64.load
      i64.ne
      br_if $__inlined_func$assembly/ts_demux/memBytesEqual$28
      drop
      local.get $3
      local.set $1
      br $while-continue|01
     end
    end
    loop $while-continue|1
     local.get $1
     local.get $5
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
      br_if $__inlined_func$assembly/ts_demux/memBytesEqual$28
      drop
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $while-continue|1
     end
    end
    i32.const 1
   end
   i32.eqz
   if
    i32.const 21270528
    local.get $0
    local.get $4
    memory.copy
    local.get $4
    global.set $assembly/ts_demux/DemuxState.spsLen
    local.get $4
    call $assembly/bitstream/parseSpsZeroAlloc
    i32.const 1
    global.set $assembly/ts_demux/DemuxState.initDirty
   end
   local.get $2
   return
  end
  local.get $3
  i32.const 8
  i32.eq
  if
   loop $while-continue|03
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
     br $while-continue|03
    end
   end
   block $__inlined_func$assembly/ts_demux/memBytesEqual$30 (result i32)
    i32.const 0
    global.get $assembly/ts_demux/DemuxState.ppsLen
    local.tee $4
    i32.const 256
    local.get $1
    local.get $1
    i32.const 256
    i32.ge_s
    select
    local.tee $5
    i32.ne
    br_if $__inlined_func$assembly/ts_demux/memBytesEqual$30
    drop
    i32.const 0
    local.set $1
    loop $while-continue|05
     local.get $1
     i32.const 8
     i32.add
     local.tee $3
     local.get $4
     i32.le_s
     if
      i32.const 0
      local.get $1
      i32.const 21270784
      i32.add
      i64.load
      local.get $0
      local.get $1
      i32.add
      i64.load
      i64.ne
      br_if $__inlined_func$assembly/ts_demux/memBytesEqual$30
      drop
      local.get $3
      local.set $1
      br $while-continue|05
     end
    end
    loop $while-continue|17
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
      br_if $__inlined_func$assembly/ts_demux/memBytesEqual$30
      drop
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $while-continue|17
     end
    end
    i32.const 1
   end
   i32.eqz
   if
    i32.const 21270784
    local.get $0
    local.get $5
    memory.copy
    local.get $5
    global.set $assembly/ts_demux/DemuxState.ppsLen
    i32.const 1
    global.set $assembly/ts_demux/DemuxState.initDirty
   end
   local.get $2
   return
  end
  local.get $3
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
  i32.const 16695296
  i32.gt_s
  if
   global.get $assembly/ts_demux/DemuxState.errorFlags
   i32.const 4
   i32.or
   global.set $assembly/ts_demux/DemuxState.errorFlags
   local.get $2
   return
  end
  global.get $assembly/ts_demux/DemuxState.videoMdatLen
  local.tee $4
  i32.const 22560832
  i32.add
  local.get $1
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $1
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $4
  i32.const 4
  i32.add
  global.set $assembly/ts_demux/DemuxState.videoMdatLen
  global.get $assembly/ts_demux/DemuxState.videoMdatLen
  i32.const 22560832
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
  local.get $3
  i32.const 5
  i32.eq
  select
 )
 (func $assembly/ts_demux/scanAndSplitVideoAu
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i64)
  (local $6 v128)
  (local $7 v128)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  global.get $assembly/ts_demux/DemuxState.videoPesLen
  local.set $3
  global.get $assembly/ts_demux/DemuxState.auScanPos
  local.set $0
  i32.const -1
  local.set $1
  loop $while-continue|0
   local.get $0
   i32.const 3
   i32.add
   local.get $3
   i32.lt_s
   if
    block $while-break|0
     local.get $0
     i32.const 32
     i32.add
     local.tee $2
     local.get $3
     i32.le_s
     if
      local.get $0
      i32.const 16814080
      i32.add
      v128.load
      local.tee $6
      local.get $0
      i32.const 16814096
      i32.add
      v128.load
      local.tee $7
      i8x16.min_u
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      i8x16.eq
      i8x16.bitmask
      i32.eqz
      if
       local.get $2
       local.set $0
       br $while-continue|0
      end
      local.get $6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      i8x16.eq
      i8x16.bitmask
      local.tee $2
      if (result i32)
       local.get $0
       local.get $2
       i32.ctz
       i32.add
      else
       local.get $0
       local.get $7
       v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
       i8x16.eq
       i8x16.bitmask
       i32.ctz
       i32.const 16
       i32.add
       i32.add
      end
      local.tee $0
      i32.const 3
      i32.add
      local.get $3
      i32.ge_s
      br_if $while-break|0
     else
      local.get $0
      i32.const 8
      i32.add
      local.tee $2
      local.get $3
      i32.le_s
      if
       local.get $0
       i32.const 16814080
       i32.add
       i64.load
       local.tee $5
       i64.const 72340172838076673
       i64.sub
       local.get $5
       i64.const -1
       i64.xor
       i64.and
       i64.const -9187201950435737472
       i64.and
       local.tee $5
       i64.eqz
       if
        local.get $2
        local.set $0
        br $while-continue|0
       end
       local.get $5
       i64.ctz
       i64.const 3
       i64.shr_u
       i32.wrap_i64
       local.get $0
       i32.add
       local.tee $0
       i32.const 3
       i32.add
       local.get $3
       i32.ge_s
       br_if $while-break|0
      else
       local.get $0
       i32.const 16814080
       i32.add
       i32.load8_u
       if
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $while-continue|0
       end
      end
     end
     local.get $0
     i32.const 16814081
     i32.add
     i32.load8_u
     if
      local.get $0
      i32.const 2
      i32.add
      local.set $0
      br $while-continue|0
     end
     local.get $0
     i32.const 16814082
     i32.add
     i32.load8_u
     local.tee $2
     i32.const 1
     i32.eq
     if (result i32)
      local.get $0
      local.tee $2
      local.get $0
      i32.const 1
      i32.sub
      local.get $0
      i32.const 0
      i32.gt_s
      if (result i32)
       local.get $0
       i32.const 16814079
       i32.add
       i32.load8_u
      else
       i32.const 1
      end
      select
      local.set $0
      local.get $2
      i32.const 3
      i32.add
     else
      local.get $2
      if (result i32)
       local.get $0
       i32.const 3
       i32.add
       local.set $0
       br $while-continue|0
      else
       local.get $0
       i32.const 3
       i32.add
       local.get $3
       i32.ge_s
       if
        local.get $0
        local.set $1
        br $while-break|0
       end
       local.get $0
       i32.const 16814083
       i32.add
       i32.load8_u
       i32.const 1
       i32.eq
       if (result i32)
        local.get $0
        i32.const 4
        i32.add
       else
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $while-continue|0
       end
      end
     end
     local.tee $2
     local.get $3
     i32.ge_s
     if
      local.get $0
      local.set $1
      br $while-break|0
     end
     local.get $2
     i32.const 16814080
     i32.add
     i32.load8_u
     i32.const 31
     i32.and
     local.set $4
     local.get $2
     i32.const 1
     i32.add
     local.get $3
     i32.ge_s
     local.set $8
     global.get $assembly/ts_demux/DemuxState.sawAudInSegment
     if (result i32)
      i32.const 0
     else
      local.get $4
      i32.const 5
      i32.eq
      local.get $4
      i32.const 1
      i32.eq
      i32.or
     end
     local.get $8
     i32.and
     if
      local.get $0
      local.set $1
      br $while-break|0
     end
     local.get $4
     i32.const 9
     i32.eq
     if
      i32.const 1
      global.set $assembly/ts_demux/DemuxState.sawAudInSegment
     end
     global.get $assembly/ts_demux/DemuxState.curAuNalStart
     i32.const 0
     i32.ge_s
     if
      i32.const 1
      global.get $assembly/ts_demux/DemuxState.auNalOverflowed
      global.get $assembly/ts_demux/DemuxState.curAuNalStart
      local.tee $9
      i32.const 0
      i32.lt_s
      local.get $0
      local.get $9
      i32.le_s
      i32.or
      select
      i32.eqz
      if
       global.get $assembly/ts_demux/DemuxState.auNalCount
       local.tee $10
       i32.const 1024
       i32.lt_s
       if
        local.get $10
        i32.const 2
        i32.shl
        local.tee $8
        i32.const 21330752
        i32.add
        local.get $9
        i32.store
        local.get $8
        i32.const 21334848
        i32.add
        local.get $0
        local.get $9
        i32.sub
        i32.store
        local.get $10
        i32.const 1
        i32.add
        global.set $assembly/ts_demux/DemuxState.auNalCount
        local.get $0
        global.set $assembly/ts_demux/DemuxState.auLastRecordedEnd
       else
        i32.const 1
        global.set $assembly/ts_demux/DemuxState.auNalOverflowed
       end
      end
      i32.const -1
      global.set $assembly/ts_demux/DemuxState.curAuNalStart
     end
     global.get $assembly/ts_demux/DemuxState.curAuHasVcl
     if (result i32)
      local.get $4
      i32.const 7
      i32.eq
      local.get $4
      i32.const 9
      i32.eq
      i32.or
      local.get $4
      i32.const 8
      i32.eq
      i32.or
      local.get $4
      i32.const 6
      i32.eq
      i32.or
      if (result i32)
       i32.const 1
      else
       global.get $assembly/ts_demux/DemuxState.sawAudInSegment
       if (result i32)
        i32.const 0
       else
        local.get $4
        i32.const 5
        i32.eq
        local.get $4
        i32.const 1
        i32.eq
        i32.or
       end
       if (result i32)
        local.get $2
        i32.const 16814081
        i32.add
        i32.load8_u
        i32.const 128
        i32.and
        i32.const 0
        i32.ne
       else
        i32.const 0
       end
      end
     else
      local.get $4
      i32.const 9
      i32.eq
      i32.const 0
      global.get $assembly/ts_demux/DemuxState.curAuHasAnyNal
      select
      i32.const 0
      i32.ne
     end
     local.get $0
     i32.const 0
     i32.gt_s
     i32.and
     if
      local.get $0
      call $assembly/ts_demux/flushVideoPes
      local.get $3
      local.get $0
      i32.sub
      local.tee $3
      i32.const 0
      i32.gt_s
      if
       i32.const 16814080
       local.get $0
       i32.const 16814080
       i32.add
       local.get $3
       memory.copy
      end
      local.get $3
      global.set $assembly/ts_demux/DemuxState.videoPesLen
      local.get $2
      local.get $0
      i32.sub
      local.set $2
      i32.const 1
      global.set $assembly/ts_demux/DemuxState.curAuActive
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.curAuHasAnyNal
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.curAuHasVcl
      i32.const 0
      global.get $assembly/ts_demux/DemuxState.pendingPesHasPts
      global.get $assembly/ts_demux/DemuxState.pendingPesUsed
      select
      if
       i32.const 1
       global.set $assembly/ts_demux/DemuxState.curAuHasPts
       global.get $assembly/ts_demux/DemuxState.pendingPesHasDts
       global.set $assembly/ts_demux/DemuxState.curAuHasDts
       global.get $assembly/ts_demux/DemuxState.pendingPesPts90k
       global.set $assembly/ts_demux/DemuxState.curAuPts90k
       global.get $assembly/ts_demux/DemuxState.pendingPesDts90k
       global.set $assembly/ts_demux/DemuxState.curAuDts90k
       i32.const 1
       global.set $assembly/ts_demux/DemuxState.pendingPesUsed
      end
     end
     global.get $assembly/ts_demux/DemuxState.curAuHasAnyNal
     i32.eqz
     if
      i32.const 1
      global.set $assembly/ts_demux/DemuxState.curAuActive
      i32.const 0
      global.get $assembly/ts_demux/DemuxState.pendingPesHasPts
      global.get $assembly/ts_demux/DemuxState.pendingPesUsed
      global.get $assembly/ts_demux/DemuxState.curAuHasPts
      i32.or
      select
      if
       i32.const 1
       global.set $assembly/ts_demux/DemuxState.curAuHasPts
       global.get $assembly/ts_demux/DemuxState.pendingPesHasDts
       global.set $assembly/ts_demux/DemuxState.curAuHasDts
       global.get $assembly/ts_demux/DemuxState.pendingPesPts90k
       global.set $assembly/ts_demux/DemuxState.curAuPts90k
       global.get $assembly/ts_demux/DemuxState.pendingPesDts90k
       global.set $assembly/ts_demux/DemuxState.curAuDts90k
       i32.const 1
       global.set $assembly/ts_demux/DemuxState.pendingPesUsed
      end
     end
     i32.const 1
     global.set $assembly/ts_demux/DemuxState.curAuHasAnyNal
     local.get $4
     i32.const 0
     i32.ne
     local.get $4
     i32.const 5
     i32.le_u
     i32.and
     if
      i32.const 1
      global.set $assembly/ts_demux/DemuxState.curAuHasVcl
     end
     local.get $2
     global.set $assembly/ts_demux/DemuxState.curAuNalStart
     local.get $2
     i32.const 1
     i32.add
     local.set $0
     br $while-continue|0
    end
   end
  end
  local.get $1
  i32.const 0
  i32.lt_s
  if (result i32)
   local.get $3
   i32.const 3
   i32.sub
   local.tee $0
   i32.const 0
   local.get $0
   i32.const 0
   i32.ge_s
   select
  else
   local.get $1
  end
  global.set $assembly/ts_demux/DemuxState.auScanPos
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
  (local $1 i64)
  (local $2 i32)
  (local $3 i64)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i64)
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.collectingVideoHdr
  global.get $assembly/ts_demux/DemuxState.videoHdrLen
  local.set $4
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoHdrLen
  i32.const 9
  global.set $assembly/ts_demux/DemuxState.videoHdrTarget
  local.get $4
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
  local.get $4
  i32.const 21271048
  i32.load8_u
  local.tee $2
  i32.const 9
  i32.add
  local.tee $5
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
   local.get $2
   i32.const 5
   i32.ge_u
   local.set $0
  end
  local.get $5
  i32.const 14
  i32.ge_u
  local.get $0
  local.get $0
  select
  local.tee $6
  local.get $6
  select
  local.tee $0
  if
   local.get $2
   i32.const 10
   i32.ge_u
   local.set $0
  end
  local.get $0
  if
   local.get $5
   i32.const 19
   i32.ge_u
   local.set $0
  end
  local.get $6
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
   i64.const 8589934591
   i64.and
   local.set $1
   block $__inlined_func$assembly/ts_demux/unwrapPts90k$32 (result i64)
    global.get $assembly/ts_demux/DemuxState.hasPtsEpoch
    i32.eqz
    if
     i32.const 1
     global.set $assembly/ts_demux/DemuxState.hasPtsEpoch
     i64.const 0
     global.set $assembly/ts_demux/DemuxState.ptsWrapEpoch
     local.get $1
     global.set $assembly/ts_demux/DemuxState.lastRawPts90k
     local.get $1
     br $__inlined_func$assembly/ts_demux/unwrapPts90k$32
    end
    local.get $1
    global.get $assembly/ts_demux/DemuxState.lastRawPts90k
    i64.sub
    local.tee $3
    i64.const -4294967296
    i64.lt_s
    if
     global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
     i64.const 8589934592
     i64.add
     global.set $assembly/ts_demux/DemuxState.ptsWrapEpoch
     local.get $1
     global.set $assembly/ts_demux/DemuxState.lastRawPts90k
     global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
     local.get $1
     i64.add
     br $__inlined_func$assembly/ts_demux/unwrapPts90k$32
    end
    global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
    i64.const 8589934592
    i64.sub
    local.get $1
    i64.add
    local.get $3
    i64.const 4294967296
    i64.gt_s
    global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
    i64.const 8589934592
    i64.ge_u
    i32.and
    br_if $__inlined_func$assembly/ts_demux/unwrapPts90k$32
    drop
    local.get $3
    i64.const -900000
    i64.lt_s
    local.get $3
    i64.const 0
    i64.ge_s
    i32.or
    if
     local.get $1
     global.set $assembly/ts_demux/DemuxState.lastRawPts90k
    end
    global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
    local.get $1
    i64.add
   end
   local.set $1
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
    i64.const 8589934591
    i64.and
    local.set $7
    block $__inlined_func$assembly/ts_demux/unwrapPts90k$33 (result i64)
     global.get $assembly/ts_demux/DemuxState.hasPtsEpoch
     i32.eqz
     if
      i32.const 1
      global.set $assembly/ts_demux/DemuxState.hasPtsEpoch
      i64.const 0
      global.set $assembly/ts_demux/DemuxState.ptsWrapEpoch
      local.get $7
      global.set $assembly/ts_demux/DemuxState.lastRawPts90k
      local.get $7
      br $__inlined_func$assembly/ts_demux/unwrapPts90k$33
     end
     local.get $7
     global.get $assembly/ts_demux/DemuxState.lastRawPts90k
     i64.sub
     local.tee $3
     i64.const -4294967296
     i64.lt_s
     if
      global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
      i64.const 8589934592
      i64.add
      global.set $assembly/ts_demux/DemuxState.ptsWrapEpoch
      local.get $7
      global.set $assembly/ts_demux/DemuxState.lastRawPts90k
      global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
      local.get $7
      i64.add
      br $__inlined_func$assembly/ts_demux/unwrapPts90k$33
     end
     global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
     i64.const 8589934592
     i64.sub
     local.get $7
     i64.add
     local.get $3
     i64.const 4294967296
     i64.gt_s
     global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
     i64.const 8589934592
     i64.ge_u
     i32.and
     br_if $__inlined_func$assembly/ts_demux/unwrapPts90k$33
     drop
     local.get $3
     i64.const -900000
     i64.lt_s
     local.get $3
     i64.const 0
     i64.ge_s
     i32.or
     if
      local.get $7
      global.set $assembly/ts_demux/DemuxState.lastRawPts90k
     end
     global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
     local.get $7
     i64.add
    end
   else
    local.get $1
   end
  else
   i64.const 0
  end
  local.get $6
  i32.const 0
  i32.ne
  global.set $assembly/ts_demux/DemuxState.pendingPesHasPts
  local.get $0
  i32.const 0
  i32.ne
  global.set $assembly/ts_demux/DemuxState.pendingPesHasDts
  local.get $1
  global.set $assembly/ts_demux/DemuxState.pendingPesPts90k
  global.set $assembly/ts_demux/DemuxState.pendingPesDts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesUsed
  i32.const 1
  global.set $assembly/ts_demux/DemuxState.curAuActive
  local.get $4
  local.get $5
  i32.sub
  local.tee $0
  i32.const 0
  i32.gt_s
  local.tee $4
  if
   local.get $5
   i32.const 21271040
   i32.add
   local.set $2
   local.get $4
   if
    block $while-break|0
     i32.const 4194304
     global.get $assembly/ts_demux/DemuxState.videoPesLen
     i32.sub
     local.get $0
     i32.lt_s
     if
      global.get $assembly/ts_demux/DemuxState.errorFlags
      i32.const 2
      i32.or
      global.set $assembly/ts_demux/DemuxState.errorFlags
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.videoPesLen
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.auScanPos
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.curAuHasAnyNal
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.curAuHasVcl
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.curAuHasPts
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.curAuHasDts
      i32.const 1
      global.set $assembly/ts_demux/DemuxState.curAuActive
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.auNalCount
      i32.const -1
      global.set $assembly/ts_demux/DemuxState.curAuNalStart
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.auNalOverflowed
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.auLastRecordedEnd
      local.get $0
      i32.const 4194304
      i32.gt_s
      if
       local.get $0
       i32.const 4194304
       i32.sub
       local.get $2
       i32.add
       local.set $2
       i32.const 4194304
       local.set $0
      end
      i32.const 16814080
      local.get $2
      local.get $0
      memory.copy
      local.get $0
      global.set $assembly/ts_demux/DemuxState.videoPesLen
      call $assembly/ts_demux/scanAndSplitVideoAu
      br $while-break|0
     end
     global.get $assembly/ts_demux/DemuxState.videoPesLen
     i32.const 16814080
     i32.add
     local.get $2
     local.get $0
     memory.copy
     global.get $assembly/ts_demux/DemuxState.videoPesLen
     local.get $0
     i32.add
     global.set $assembly/ts_demux/DemuxState.videoPesLen
     call $assembly/ts_demux/scanAndSplitVideoAu
    end
   end
  end
 )
 (func $assembly/index/runRemuxFromParams (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  i32.const 1024
  i32.load
  local.set $0
  i32.const 1028
  i32.load
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.errorFlags
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.trackAdded
  local.get $0
  i32.const 16777216
  i32.gt_s
  local.tee $2
  local.get $0
  i32.const 0
  i32.le_s
  i32.or
  if
   local.get $2
   if
    i32.const 1
    global.set $assembly/ts_demux/DemuxState.errorFlags
   end
   i32.const 2048
   i32.const 0
   i32.store
   i32.const 2100
   global.get $assembly/ts_demux/DemuxState.errorFlags
   i32.store
   i32.const 2120
   i32.const 0
   i32.store
   i32.const 0
   return
  end
  i32.const 1
  i32.eq
  if
   local.get $0
   call $assembly/ts_demux/demuxRawAacBuffer
  else
   local.get $0
   call $assembly/ts_demux/demuxTsBuffer
  end
  call $assembly/index/finalizeRemux
 )
 (func $assembly/ts_demux/validateAndGetSectionInfo (param $0 i32) (param $1 i32) (param $2 i32) (result i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  local.get $2
  i32.const 8
  i32.lt_s
  if
   i32.const 0
   return
  end
  local.get $0
  local.get $1
  local.get $2
  i32.add
  i32.const 4
  i32.sub
  local.tee $4
  i32.const 3
  i32.add
  i32.add
  i32.load8_u
  local.get $0
  local.get $4
  i32.add
  i32.load8_u
  i32.const 24
  i32.shl
  local.get $0
  local.get $4
  i32.const 1
  i32.add
  i32.add
  i32.load8_u
  i32.const 16
  i32.shl
  i32.or
  local.get $0
  local.get $4
  i32.const 2
  i32.add
  i32.add
  i32.load8_u
  i32.const 8
  i32.shl
  i32.or
  i32.or
  if
   local.get $0
   local.get $1
   i32.add
   local.set $5
   i32.const -1
   local.set $0
   loop $for-loop|0
    local.get $2
    local.get $3
    i32.gt_s
    if
     local.get $0
     local.get $3
     local.get $5
     i32.add
     i32.load8_u
     i32.const 24
     i32.shl
     i32.xor
     local.set $0
     i32.const 0
     local.set $1
     loop $for-loop|1
      local.get $1
      i32.const 8
      i32.lt_s
      if
       local.get $0
       i32.const 1
       i32.shl
       local.tee $4
       i32.const 79764919
       i32.xor
       local.get $4
       local.get $0
       i32.const -2147483648
       i32.and
       select
       local.set $0
       local.get $1
       i32.const 1
       i32.add
       local.set $1
       br $for-loop|1
      end
     end
     local.get $3
     i32.const 1
     i32.add
     local.set $3
     br $for-loop|0
    end
   end
  else
   i32.const 0
   local.set $0
  end
  local.get $0
  if
   i32.const 0
   return
  end
  i32.const 1
 )
 (func $assembly/ts_demux/scanAdtsFrames@varargs (param $0 i32) (param $1 i32) (param $2 i32) (param $3 i64) (param $4 i32) (result i32)
  (local $5 i32)
  block $2of2
   block $1of2
    block $0of2
     block $outOfRange
      global.get $~argumentsLength
      i32.const 4
      i32.sub
      br_table $0of2 $1of2 $2of2 $outOfRange
     end
     unreachable
    end
    i32.const 1
    local.set $4
   end
   i32.const -1
   local.set $5
  end
  local.get $0
  local.get $1
  local.get $2
  local.get $3
  local.get $4
  local.get $5
  call $assembly/ts_demux/scanAdtsFrames
 )
 (func $assembly/ts_demux/scanAdtsFrames (param $0 i32) (param $1 i32) (param $2 i32) (param $3 i64) (param $4 i32) (param $5 i32) (result i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i64)
  (local $10 i32)
  (local $11 i32)
  (local $12 i32)
  (local $13 i32)
  loop $while-continue|0
   local.get $1
   i32.const 7
   i32.add
   local.get $2
   i32.le_s
   if
    block $while-break|0
     local.get $1
     local.get $5
     i32.ge_s
     local.get $5
     i32.const 0
     i32.ge_s
     i32.and
     br_if $while-break|0
     global.get $assembly/ts_demux/DemuxState.audioSampleCount
     i32.const 4096
     i32.ge_s
     if
      global.get $assembly/ts_demux/DemuxState.errorFlags
      i32.const 32
      i32.or
      global.set $assembly/ts_demux/DemuxState.errorFlags
      br $while-break|0
     end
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
      local.tee $11
      i32.const 6
      i32.shr_u
      i32.const 1
      i32.add
      local.set $12
      local.get $11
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
      local.tee $6
      i32.const 6
      i32.shr_u
      i32.or
      local.set $13
      local.get $6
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
      local.tee $8
      i32.const 7
      i32.const 9
      local.get $1
      i32.const 1
      i32.add
      local.tee $6
      local.get $0
      i32.add
      i32.load8_u
      i32.const 1
      i32.and
      select
      local.tee $10
      i32.le_s
      local.get $11
      i32.const 2
      i32.shr_u
      i32.const 15
      i32.and
      local.tee $11
      i32.const 12
      i32.gt_u
      i32.or
      if
       local.get $6
       local.set $1
       br $while-continue|0
      end
      local.get $1
      local.get $8
      i32.add
      local.get $2
      i32.gt_s
      br_if $while-break|0
      block $assembly/ts_demux/getSampleRateByIdx|inlined.0 (result i32)
       i32.const 96000
       local.get $11
       i32.eqz
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 88200
       local.get $11
       i32.const 1
       i32.eq
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 64000
       local.get $11
       i32.const 2
       i32.eq
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 48000
       local.get $11
       i32.const 3
       i32.eq
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 44100
       local.get $11
       i32.const 4
       i32.eq
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 32000
       local.get $11
       i32.const 5
       i32.eq
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 24000
       local.get $11
       i32.const 6
       i32.eq
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 22050
       local.get $11
       i32.const 7
       i32.eq
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 16000
       local.get $11
       i32.const 8
       i32.eq
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 12000
       local.get $11
       i32.const 9
       i32.eq
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 11025
       local.get $11
       i32.const 10
       i32.eq
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 8000
       local.get $11
       i32.const 11
       i32.eq
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 7350
       local.get $11
       i32.const 12
       i32.eq
       br_if $assembly/ts_demux/getSampleRateByIdx|inlined.0
       drop
       i32.const 48000
      end
      local.set $6
      global.get $assembly/ts_demux/DemuxState.hasAudioConfig
      i32.eqz
      global.get $assembly/ts_demux/DemuxState.audioFreqIdx
      local.get $11
      i32.ne
      i32.or
      local.get $13
      i32.const 2
      local.get $13
      select
      local.tee $13
      global.get $assembly/ts_demux/DemuxState.audioChannels
      i32.ne
      i32.or
      global.get $assembly/ts_demux/DemuxState.audioProfile
      local.get $12
      i32.ne
      i32.or
      if
       local.get $12
       global.set $assembly/ts_demux/DemuxState.audioProfile
       local.get $11
       global.set $assembly/ts_demux/DemuxState.audioFreqIdx
       local.get $13
       global.set $assembly/ts_demux/DemuxState.audioChannels
       local.get $6
       global.set $assembly/ts_demux/DemuxState.audioSampleRate
       i32.const 1
       global.set $assembly/ts_demux/DemuxState.hasAudioConfig
       i32.const 1
       global.set $assembly/ts_demux/DemuxState.initDirty
       local.get $7
       i32.const 1
       global.get $assembly/ts_demux/DemuxState.hasAudioClock
       select
       i32.eqz
       if
        local.get $3
        local.get $6
        i64.extend_i32_s
        i64.mul
        i64.const 45000
        i64.add
        i64.const 90000
        i64.div_u
        global.set $assembly/ts_demux/DemuxState.expectedAudioSamples
       end
      end
      local.get $7
      i32.eqz
      if
       global.get $assembly/ts_demux/DemuxState.hasAudioClock
       if
        local.get $4
        if
         local.get $3
         local.get $6
         i64.extend_i32_s
         i64.mul
         i64.const 45000
         i64.add
         i64.const 90000
         i64.div_u
         local.tee $9
         global.get $assembly/ts_demux/DemuxState.expectedAudioSamples
         i64.sub
         global.get $assembly/ts_demux/DemuxState.expectedAudioSamples
         local.get $9
         i64.sub
         local.get $9
         global.get $assembly/ts_demux/DemuxState.expectedAudioSamples
         i64.ge_u
         select
         i64.const 64
         i64.gt_u
         if
          local.get $9
          global.set $assembly/ts_demux/DemuxState.expectedAudioSamples
         end
        end
       else
        local.get $3
        local.get $6
        i64.extend_i32_s
        i64.mul
        i64.const 45000
        i64.add
        i64.const 90000
        i64.div_u
        global.set $assembly/ts_demux/DemuxState.expectedAudioSamples
        i32.const 1
        global.set $assembly/ts_demux/DemuxState.hasAudioClock
       end
       global.get $assembly/ts_demux/DemuxState.audioSampleCount
       i32.eqz
       if
        global.get $assembly/ts_demux/DemuxState.expectedAudioSamples
        global.set $assembly/ts_demux/DemuxState.firstAudioTimeSamples
        i32.const 21338944
        local.get $4
        if (result i64)
         local.get $3
        else
         global.get $assembly/ts_demux/DemuxState.firstAudioTimeSamples
         i64.const 90000
         i64.mul
         local.get $6
         i64.extend_i32_s
         i64.div_u
        end
        i64.store
       end
      end
      local.get $8
      local.get $10
      i32.sub
      local.tee $6
      global.get $assembly/ts_demux/DemuxState.audioMdatLen
      i32.add
      i32.const 1048576
      i32.gt_s
      if
       global.get $assembly/ts_demux/DemuxState.errorFlags
       i32.const 8
       i32.or
       global.set $assembly/ts_demux/DemuxState.errorFlags
       br $while-break|0
      end
      global.get $assembly/ts_demux/DemuxState.audioMdatLen
      local.tee $11
      i32.const 21422144
      i32.add
      local.get $0
      local.get $1
      local.get $10
      i32.add
      i32.add
      local.get $6
      memory.copy
      global.get $assembly/ts_demux/DemuxState.audioMdatLen
      local.get $6
      i32.add
      global.set $assembly/ts_demux/DemuxState.audioMdatLen
      global.get $assembly/ts_demux/DemuxState.audioSampleCount
      local.tee $10
      i32.const 2
      i32.shl
      local.tee $12
      i32.const 21371712
      i32.add
      local.get $11
      i32.store
      local.get $12
      i32.const 21388096
      i32.add
      local.get $6
      i32.store
      local.get $12
      i32.const 21404480
      i32.add
      i32.const 1024
      i32.store
      local.get $10
      i32.const 1
      i32.add
      global.set $assembly/ts_demux/DemuxState.audioSampleCount
      global.get $assembly/ts_demux/DemuxState.expectedAudioSamples
      i64.const 1024
      i64.add
      global.set $assembly/ts_demux/DemuxState.expectedAudioSamples
      local.get $7
      i32.const 1
      i32.add
      local.set $7
      local.get $1
      local.get $8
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
  local.get $7
  i32.const 0
  i32.gt_s
  if
   global.get $assembly/ts_demux/DemuxState.expectedAudioSamples
   i64.const 90000
   i64.mul
   global.get $assembly/ts_demux/DemuxState.audioSampleRate
   i64.extend_i32_s
   i64.div_u
   local.tee $3
   global.set $assembly/ts_demux/DemuxState.expectedAudioPts90k
   local.get $3
   global.get $assembly/ts_demux/DemuxState.lastPts90k
   i64.gt_u
   global.get $assembly/ts_demux/DemuxState.lastPts90k
   local.get $3
   i64.sub
   i64.const 900000
   i64.gt_u
   i32.or
   if
    local.get $3
    global.set $assembly/ts_demux/DemuxState.lastPts90k
   end
  end
  local.get $1
 )
 (func $assembly/ts_demux/processPsiPacket (param $0 i32) (param $1 i32) (param $2 i32) (param $3 i32) (param $4 i32)
  local.get $3
  if
   local.get $1
   local.get $2
   i32.ge_s
   if
    return
   end
   local.get $1
   i32.const 36864
   i32.add
   i32.load8_u
   local.get $1
   i32.const 1
   i32.add
   i32.add
   local.tee $1
   i32.const 3
   i32.add
   local.get $2
   i32.gt_s
   if
    return
   end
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
   i32.const 3
   i32.add
   local.tee $3
   local.get $1
   i32.add
   local.get $2
   i32.le_s
   if
    i32.const 0
    global.set $assembly/ts_demux/DemuxState.psiLen
    i32.const -1
    global.set $assembly/ts_demux/DemuxState.psiPid
    local.get $4
    if
     i32.const 36864
     local.get $1
     local.get $2
     call $assembly/ts_demux/parsePatSection
    else
     i32.const 36864
     local.get $1
     local.get $2
     call $assembly/ts_demux/parsePmtSection
    end
    return
   end
   local.get $3
   i32.const 4096
   i32.le_u
   if
    i32.const 5120
    local.get $1
    i32.const 36864
    i32.add
    local.get $2
    local.get $1
    i32.sub
    local.tee $1
    local.get $3
    local.get $1
    local.get $3
    i32.lt_s
    select
    local.tee $1
    memory.copy
    local.get $0
    global.set $assembly/ts_demux/DemuxState.psiPid
    local.get $3
    global.set $assembly/ts_demux/DemuxState.psiTarget
    local.get $1
    global.set $assembly/ts_demux/DemuxState.psiLen
   end
   return
  end
  global.get $assembly/ts_demux/DemuxState.psiPid
  local.get $0
  i32.eq
  global.get $assembly/ts_demux/DemuxState.psiLen
  i32.const 0
  i32.gt_s
  i32.and
  global.get $assembly/ts_demux/DemuxState.psiLen
  global.get $assembly/ts_demux/DemuxState.psiTarget
  i32.lt_s
  i32.and
  if
   local.get $2
   local.get $1
   i32.sub
   local.tee $0
   global.get $assembly/ts_demux/DemuxState.psiTarget
   global.get $assembly/ts_demux/DemuxState.psiLen
   i32.sub
   local.tee $2
   local.get $0
   local.get $2
   i32.lt_s
   select
   local.tee $0
   i32.const 0
   i32.gt_s
   if
    global.get $assembly/ts_demux/DemuxState.psiLen
    i32.const 5120
    i32.add
    local.get $1
    i32.const 36864
    i32.add
    local.get $0
    memory.copy
    global.get $assembly/ts_demux/DemuxState.psiLen
    local.get $0
    i32.add
    global.set $assembly/ts_demux/DemuxState.psiLen
   end
   global.get $assembly/ts_demux/DemuxState.psiLen
   global.get $assembly/ts_demux/DemuxState.psiTarget
   i32.ge_s
   if
    global.get $assembly/ts_demux/DemuxState.psiLen
    local.set $0
    i32.const 0
    global.set $assembly/ts_demux/DemuxState.psiLen
    i32.const -1
    global.set $assembly/ts_demux/DemuxState.psiPid
    local.get $4
    if
     i32.const 5120
     i32.const 0
     local.get $0
     call $assembly/ts_demux/parsePatSection
    else
     i32.const 5120
     i32.const 0
     local.get $0
     call $assembly/ts_demux/parsePmtSection
    end
   end
  end
 )
 (func $assembly/ts_demux/parsePmtSection (param $0 i32) (param $1 i32) (param $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  local.get $1
  i32.const 12
  i32.add
  local.get $2
  i32.gt_s
  if
   return
  end
  local.get $0
  local.get $1
  i32.add
  i32.load8_u
  i32.const 2
  i32.ne
  if
   return
  end
  local.get $2
  local.get $1
  local.get $0
  local.get $1
  i32.const 2
  i32.add
  i32.add
  i32.load8_u
  local.get $0
  local.get $1
  i32.const 1
  i32.add
  i32.add
  i32.load8_u
  i32.const 15
  i32.and
  i32.const 8
  i32.shl
  i32.or
  local.tee $2
  i32.const 3
  i32.add
  local.tee $4
  i32.add
  i32.lt_s
  local.get $2
  i32.const 13
  i32.lt_u
  i32.or
  if
   return
  end
  local.get $0
  local.get $1
  i32.const 5
  i32.add
  i32.add
  i32.load8_u
  local.tee $2
  i32.const 1
  i32.and
  i32.eqz
  if
   return
  end
  local.get $2
  i32.const 1
  i32.shr_u
  i32.const 31
  i32.and
  local.tee $5
  global.get $assembly/ts_demux/DemuxState.pmtVersion
  i32.eq
  if (result i32)
   global.get $assembly/ts_demux/DemuxState.audioPid
   global.get $assembly/ts_demux/DemuxState.videoPid
   i32.and
   i32.const 0
   i32.ge_s
  else
   i32.const 0
  end
  if
   return
  end
  local.get $0
  local.get $1
  local.get $4
  call $assembly/ts_demux/validateAndGetSectionInfo
  i32.eqz
  if
   return
  end
  local.get $1
  local.get $4
  i32.add
  i32.const 4
  i32.sub
  local.set $7
  local.get $1
  i32.const 12
  i32.add
  local.get $0
  local.get $1
  i32.const 11
  i32.add
  i32.add
  i32.load8_u
  local.get $0
  local.get $1
  i32.const 10
  i32.add
  i32.add
  i32.load8_u
  i32.const 15
  i32.and
  i32.const 8
  i32.shl
  i32.or
  i32.add
  local.set $1
  i32.const 0
  local.set $2
  loop $while-continue|0
   local.get $1
   i32.const 5
   i32.add
   local.get $7
   i32.le_s
   if
    local.get $0
    local.get $1
    i32.const 2
    i32.add
    i32.add
    i32.load8_u
    local.get $0
    local.get $1
    i32.const 1
    i32.add
    i32.add
    i32.load8_u
    i32.const 31
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.set $6
    local.get $0
    local.get $1
    i32.const 4
    i32.add
    i32.add
    i32.load8_u
    local.get $0
    local.get $1
    i32.const 3
    i32.add
    i32.add
    i32.load8_u
    i32.const 15
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.set $8
    local.get $2
    i32.eqz
    local.get $0
    local.get $1
    i32.add
    i32.load8_u
    local.tee $4
    i32.const 27
    i32.eq
    i32.and
    if
     local.get $6
     global.set $assembly/ts_demux/DemuxState.videoPid
     i32.const 1
     local.set $2
    else
     local.get $3
     i32.eqz
     local.get $4
     i32.const 15
     i32.eq
     i32.and
     if
      local.get $6
      global.set $assembly/ts_demux/DemuxState.audioPid
      i32.const 1
      local.set $3
     end
    end
    local.get $1
    local.get $8
    i32.const 5
    i32.add
    i32.add
    local.set $1
    br $while-continue|0
   end
  end
  local.get $2
  local.get $3
  i32.or
  if
   local.get $5
   global.set $assembly/ts_demux/DemuxState.pmtVersion
  end
 )
 (func $assembly/ts_demux/parsePatSection (param $0 i32) (param $1 i32) (param $2 i32)
  (local $3 i32)
  (local $4 i32)
  local.get $1
  i32.const 8
  i32.add
  local.get $2
  i32.gt_s
  if
   return
  end
  local.get $0
  local.get $1
  i32.add
  i32.load8_u
  if
   return
  end
  local.get $0
  local.get $1
  i32.const 2
  i32.add
  i32.add
  i32.load8_u
  local.get $0
  local.get $1
  i32.const 1
  i32.add
  i32.add
  i32.load8_u
  i32.const 15
  i32.and
  i32.const 8
  i32.shl
  i32.or
  local.tee $3
  i32.const 3
  i32.add
  local.tee $4
  local.get $1
  i32.add
  local.get $2
  i32.gt_s
  local.get $3
  i32.const 9
  i32.lt_u
  i32.or
  if
   return
  end
  local.get $0
  local.get $1
  i32.const 5
  i32.add
  i32.add
  i32.load8_u
  local.tee $2
  i32.const 1
  i32.and
  i32.eqz
  if
   return
  end
  local.get $2
  i32.const 1
  i32.shr_u
  i32.const 31
  i32.and
  local.tee $2
  global.get $assembly/ts_demux/DemuxState.patVersion
  i32.eq
  global.get $assembly/ts_demux/DemuxState.pmtPid
  i32.const 0
  i32.ge_s
  i32.and
  if
   return
  end
  local.get $0
  local.get $1
  local.get $4
  call $assembly/ts_demux/validateAndGetSectionInfo
  i32.eqz
  if
   return
  end
  local.get $1
  local.get $4
  i32.add
  i32.const 4
  i32.sub
  local.set $3
  local.get $1
  i32.const 8
  i32.add
  local.set $1
  loop $while-continue|0
   local.get $1
   i32.const 4
   i32.add
   local.get $3
   i32.le_s
   if
    local.get $0
    local.get $1
    i32.const 3
    i32.add
    i32.add
    i32.load8_u
    local.get $0
    local.get $1
    i32.const 2
    i32.add
    i32.add
    i32.load8_u
    i32.const 31
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.set $4
    local.get $0
    local.get $1
    i32.const 1
    i32.add
    i32.add
    i32.load8_u
    local.get $0
    local.get $1
    i32.add
    i32.load8_u
    i32.const 8
    i32.shl
    i32.or
    if
     global.get $assembly/ts_demux/DemuxState.pmtPid
     local.get $4
     i32.ne
     if
      local.get $4
      global.set $assembly/ts_demux/DemuxState.pmtPid
      i32.const -1
      global.set $assembly/ts_demux/DemuxState.pmtVersion
     end
     local.get $2
     global.set $assembly/ts_demux/DemuxState.patVersion
     return
    end
    local.get $1
    i32.const 4
    i32.add
    local.set $1
    br $while-continue|0
   end
  end
 )
 (func $assembly/ts_demux/flushVideoPes (param $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i64)
  (local $4 i32)
  (local $5 i32)
  (local $6 i64)
  (local $7 i32)
  (local $8 v128)
  (local $9 v128)
  (local $10 i64)
  block $folding-inner0
   local.get $0
   i32.const 0
   i32.le_s
   br_if $folding-inner0
   global.get $assembly/ts_demux/DemuxState.videoSampleCount
   i32.const 2048
   i32.ge_s
   if
    global.get $assembly/ts_demux/DemuxState.errorFlags
    i32.const 16
    i32.or
    global.set $assembly/ts_demux/DemuxState.errorFlags
    br $folding-inner0
   end
   global.get $assembly/ts_demux/DemuxState.lastVideoDts90k
   global.get $assembly/ts_demux/DemuxState.lastVideoDur
   i64.extend_i32_u
   i64.add
   global.get $assembly/ts_demux/DemuxState.lastVideoPts90k
   global.get $assembly/ts_demux/DemuxState.hasVideoDts
   select
   local.tee $3
   local.set $6
   global.get $assembly/ts_demux/DemuxState.curAuHasPts
   if
    global.get $assembly/ts_demux/DemuxState.curAuDts90k
    global.get $assembly/ts_demux/DemuxState.curAuPts90k
    local.tee $6
    global.get $assembly/ts_demux/DemuxState.curAuHasDts
    select
    local.set $3
   end
   global.get $assembly/ts_demux/DemuxState.lastVideoDts90k
   local.get $3
   i64.gt_u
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
   if
    global.get $assembly/ts_demux/DemuxState.lastVideoDts90k
    local.set $3
   end
   global.get $assembly/ts_demux/DemuxState.videoMdatLen
   local.set $7
   global.get $assembly/ts_demux/DemuxState.auNalCount
   local.set $4
   loop $for-loop|0
    local.get $2
    local.get $4
    i32.lt_s
    if
     local.get $2
     i32.const 2
     i32.shl
     local.tee $5
     i32.const 21330752
     i32.add
     i32.load
     i32.const 16814080
     i32.add
     local.get $5
     i32.const 21334848
     i32.add
     i32.load
     local.get $1
     call $assembly/ts_demux/handleNalUnit
     local.set $1
     local.get $2
     i32.const 1
     i32.add
     local.set $2
     br $for-loop|0
    end
   end
   global.get $assembly/ts_demux/DemuxState.auNalOverflowed
   if (result i32)
    global.get $assembly/ts_demux/DemuxState.auLastRecordedEnd
    local.set $2
    i32.const -1
    local.set $5
    loop $while-continue|1
     local.get $2
     i32.const 2
     i32.add
     local.get $0
     i32.lt_s
     if
      block $while-break|1
       local.get $2
       i32.const 32
       i32.add
       local.tee $4
       local.get $0
       i32.le_s
       if
        local.get $2
        i32.const 16814080
        i32.add
        v128.load
        local.tee $8
        local.get $2
        i32.const 16814096
        i32.add
        v128.load
        local.tee $9
        i8x16.min_u
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        i8x16.eq
        i8x16.bitmask
        i32.eqz
        if
         local.get $4
         local.set $2
         br $while-continue|1
        end
        local.get $8
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        i8x16.eq
        i8x16.bitmask
        local.tee $4
        if (result i32)
         local.get $2
         local.get $4
         i32.ctz
         i32.add
        else
         local.get $2
         local.get $9
         v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
         i8x16.eq
         i8x16.bitmask
         i32.ctz
         i32.const 16
         i32.add
         i32.add
        end
        local.tee $2
        i32.const 2
        i32.add
        local.get $0
        i32.ge_s
        br_if $while-break|1
       else
        local.get $2
        i32.const 8
        i32.add
        local.tee $4
        local.get $0
        i32.le_s
        if
         local.get $2
         i32.const 16814080
         i32.add
         i64.load
         local.tee $10
         i64.const 72340172838076673
         i64.sub
         local.get $10
         i64.const -1
         i64.xor
         i64.and
         i64.const -9187201950435737472
         i64.and
         local.tee $10
         i64.eqz
         if
          local.get $4
          local.set $2
          br $while-continue|1
         end
         local.get $10
         i64.ctz
         i64.const 3
         i64.shr_u
         i32.wrap_i64
         local.get $2
         i32.add
         local.tee $2
         i32.const 2
         i32.add
         local.get $0
         i32.ge_s
         br_if $while-break|1
        else
         local.get $2
         i32.const 16814080
         i32.add
         i32.load8_u
         if
          local.get $2
          i32.const 1
          i32.add
          local.set $2
          br $while-continue|1
         end
        end
       end
       local.get $2
       i32.const 16814081
       i32.add
       i32.load8_u
       if
        local.get $2
        i32.const 2
        i32.add
        local.set $2
        br $while-continue|1
       end
       local.get $2
       i32.const 16814082
       i32.add
       i32.load8_u
       local.tee $4
       i32.const 1
       i32.eq
       if (result i32)
        i32.const 3
       else
        local.get $4
        if (result i32)
         local.get $2
         i32.const 3
         i32.add
         local.set $2
         br $while-continue|1
        else
         i32.const 4
         i32.const 0
         local.get $2
         i32.const 3
         i32.add
         local.get $0
         i32.lt_s
         if (result i32)
          local.get $2
          i32.const 16814083
          i32.add
          i32.load8_u
          i32.const 1
          i32.eq
         else
          i32.const 0
         end
         select
        end
       end
       local.tee $4
       if
        local.get $2
        local.get $5
        i32.gt_s
        local.get $5
        i32.const 0
        i32.ge_s
        i32.and
        if
         local.get $5
         i32.const 16814080
         i32.add
         local.get $2
         local.get $5
         i32.sub
         local.get $1
         call $assembly/ts_demux/handleNalUnit
         local.set $1
        end
        local.get $2
        local.get $4
        i32.add
        local.tee $2
        local.set $5
       else
        local.get $2
        i32.const 1
        i32.add
        local.set $2
       end
       br $while-continue|1
      end
     end
    end
    local.get $0
    local.get $5
    i32.gt_s
    local.get $5
    i32.const 0
    i32.ge_s
    i32.and
    if (result i32)
     local.get $5
     i32.const 16814080
     i32.add
     local.get $0
     local.get $5
     i32.sub
     local.get $1
     call $assembly/ts_demux/handleNalUnit
    else
     local.get $1
    end
   else
    global.get $assembly/ts_demux/DemuxState.curAuNalStart
    local.get $0
    i32.lt_s
    global.get $assembly/ts_demux/DemuxState.curAuNalStart
    i32.const 0
    i32.ge_s
    i32.and
    if (result i32)
     global.get $assembly/ts_demux/DemuxState.curAuNalStart
     local.tee $5
     global.get $assembly/ts_demux/DemuxState.auScanPos
     local.tee $2
     local.get $2
     local.get $5
     i32.lt_s
     select
     local.set $2
     loop $while-continue|2
      local.get $2
      i32.const 2
      i32.add
      local.get $0
      i32.lt_s
      if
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
       i32.eqz
       if
        local.get $2
        i32.const 16814082
        i32.add
        i32.load8_u
        local.tee $4
        i32.const 1
        i32.eq
        if (result i32)
         i32.const 3
        else
         i32.const 4
         i32.const 0
         local.get $4
         i32.eqz
         local.get $2
         i32.const 3
         i32.add
         local.get $0
         i32.lt_s
         i32.and
         if (result i32)
          local.get $2
          i32.const 16814083
          i32.add
          i32.load8_u
          i32.const 1
          i32.eq
         else
          i32.const 0
         end
         select
        end
        local.tee $4
        if
         local.get $2
         local.get $5
         i32.gt_s
         if
          local.get $5
          i32.const 16814080
          i32.add
          local.get $2
          local.get $5
          i32.sub
          local.get $1
          call $assembly/ts_demux/handleNalUnit
          local.set $1
         end
         local.get $2
         local.get $4
         i32.add
         local.tee $2
         local.set $5
         br $while-continue|2
        end
       end
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|2
      end
     end
     local.get $0
     local.get $5
     i32.gt_s
     if (result i32)
      local.get $5
      i32.const 16814080
      i32.add
      local.get $0
      local.get $5
      i32.sub
      local.get $1
      call $assembly/ts_demux/handleNalUnit
     else
      local.get $1
     end
    else
     local.get $1
    end
   end
   local.set $0
   global.get $assembly/ts_demux/DemuxState.ppsLen
   i32.eqz
   global.get $assembly/ts_demux/DemuxState.spsLen
   i32.eqz
   i32.or
   if
    local.get $7
    global.set $assembly/ts_demux/DemuxState.videoMdatLen
    br $folding-inner0
   end
   global.get $assembly/ts_demux/DemuxState.videoMdatLen
   local.get $7
   i32.sub
   local.tee $1
   i32.const 0
   i32.gt_s
   if
    global.get $assembly/ts_demux/DemuxState.curAuHasPts
    if
     local.get $6
     global.set $assembly/ts_demux/DemuxState.lastVideoPts90k
     local.get $6
     global.get $assembly/ts_demux/DemuxState.lastPts90k
     i64.gt_u
     global.get $assembly/ts_demux/DemuxState.lastPts90k
     local.get $6
     i64.sub
     i64.const 900000
     i64.gt_u
     i32.or
     if
      local.get $6
      global.set $assembly/ts_demux/DemuxState.lastPts90k
     end
    end
    local.get $3
    global.set $assembly/ts_demux/DemuxState.lastVideoDts90k
    i32.const 1
    global.set $assembly/ts_demux/DemuxState.hasVideoDts
    global.get $assembly/ts_demux/DemuxState.videoSampleCount
    local.tee $2
    i32.const 3
    i32.shl
    local.tee $4
    i32.const 21279552
    i32.add
    local.get $6
    i64.store
    local.get $4
    i32.const 21295936
    i32.add
    local.get $3
    i64.store
    local.get $2
    i32.const 2
    i32.shl
    local.tee $4
    i32.const 21312320
    i32.add
    local.get $7
    i32.store
    local.get $4
    i32.const 21320512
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
   global.set $assembly/ts_demux/DemuxState.curAuActive
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.curAuHasAnyNal
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.curAuHasVcl
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.curAuHasPts
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.curAuHasDts
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.auNalCount
   i32.const -1
   global.set $assembly/ts_demux/DemuxState.curAuNalStart
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.auNalOverflowed
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.auLastRecordedEnd
   return
  end
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuActive
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasAnyNal
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasVcl
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasPts
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasDts
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auNalCount
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.curAuNalStart
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auNalOverflowed
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auLastRecordedEnd
 )
 (func $assembly/ts_demux/flushAudioPes
  (local $0 i64)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i64)
  global.get $assembly/ts_demux/DemuxState.audioPesLen
  local.tee $2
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
  i32.const 21008392
  i32.load8_u
  i32.const 9
  i32.add
  local.tee $3
  local.get $2
  i32.ge_s
  if
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.audioPesLen
   return
  end
  global.get $assembly/ts_demux/DemuxState.expectedAudioPts90k
  local.set $0
  i32.const 128
  i32.and
  i32.const 0
  i32.ne
  local.tee $1
  if
   local.get $2
   i32.const 14
   i32.ge_s
   local.set $1
  end
  local.get $1
  if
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
   i64.const 8589934591
   i64.and
   local.set $0
   block $__inlined_func$assembly/ts_demux/unwrapPts90k$34 (result i64)
    global.get $assembly/ts_demux/DemuxState.hasPtsEpoch
    i32.eqz
    if
     i32.const 1
     global.set $assembly/ts_demux/DemuxState.hasPtsEpoch
     i64.const 0
     global.set $assembly/ts_demux/DemuxState.ptsWrapEpoch
     local.get $0
     global.set $assembly/ts_demux/DemuxState.lastRawPts90k
     local.get $0
     br $__inlined_func$assembly/ts_demux/unwrapPts90k$34
    end
    local.get $0
    global.get $assembly/ts_demux/DemuxState.lastRawPts90k
    i64.sub
    local.tee $4
    i64.const -4294967296
    i64.lt_s
    if
     global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
     i64.const 8589934592
     i64.add
     global.set $assembly/ts_demux/DemuxState.ptsWrapEpoch
     local.get $0
     global.set $assembly/ts_demux/DemuxState.lastRawPts90k
     global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
     local.get $0
     i64.add
     br $__inlined_func$assembly/ts_demux/unwrapPts90k$34
    end
    global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
    i64.const 8589934592
    i64.sub
    local.get $0
    i64.add
    local.get $4
    i64.const 4294967296
    i64.gt_s
    global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
    i64.const 8589934592
    i64.ge_u
    i32.and
    br_if $__inlined_func$assembly/ts_demux/unwrapPts90k$34
    drop
    local.get $4
    i64.const -900000
    i64.lt_s
    local.get $4
    i64.const 0
    i64.ge_s
    i32.or
    if
     local.get $0
     global.set $assembly/ts_demux/DemuxState.lastRawPts90k
    end
    global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
    local.get $0
    i64.add
   end
   local.set $0
  end
  i32.const 5
  global.set $~argumentsLength
  i32.const 21008384
  local.get $3
  local.get $2
  local.get $0
  local.get $1
  call $assembly/ts_demux/scanAdtsFrames@varargs
  drop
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
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.patVersion
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.pmtVersion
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
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.errorFlags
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
  global.set $assembly/ts_demux/DemuxState.hasAudioClock
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.expectedAudioSamples
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.firstAudioTimeSamples
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.hasPtsEpoch
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.lastRawPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.ptsWrapEpoch
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.lastVideoCc
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.lastAudioCc
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.psiLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.psiTarget
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.psiPid
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.adtsCarryLen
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
  global.set $assembly/ts_demux/DemuxState.curAuHasAnyNal
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasVcl
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasPts
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasDts
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.curAuPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.curAuDts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesHasPts
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesHasDts
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesDts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesUsed
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.sawAudInSegment
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auScanPos
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auNalCount
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.curAuNalStart
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auNalOverflowed
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auLastRecordedEnd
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
  (local $3 i64)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  (local $11 i32)
  (local $12 i64)
  (local $13 i32)
  global.get $assembly/ts_demux/DemuxState.audioSampleCount
  local.tee $9
  i32.const 0
  i32.gt_s
  local.get $1
  local.get $1
  select
  local.tee $5
  global.get $assembly/ts_demux/DemuxState.videoSampleCount
  local.tee $11
  i32.const 0
  i32.gt_s
  local.get $0
  local.get $0
  select
  local.tee $8
  i32.or
  i32.eqz
  if
   i32.const 0
   global.set $assembly/fmp4_mux/MuxState.mediaLen
   i32.const 0
   global.set $assembly/fmp4_mux/MuxState.mediaOffset
   return
  end
  i32.const 22478912
  i32.const 0
  i32.store
  i32.const 22478916
  i32.const 109
  i32.store8
  i32.const 22478917
  i32.const 111
  i32.store8
  i32.const 22478918
  i32.const 111
  i32.store8
  i32.const 22478919
  i32.const 102
  i32.store8
  i32.const 22478920
  i32.const 0
  i32.store
  i32.const 22478924
  i32.const 109
  i32.store8
  i32.const 22478925
  i32.const 102
  i32.store8
  i32.const 22478926
  i32.const 104
  i32.store8
  i32.const 22478927
  i32.const 100
  i32.store8
  i32.const 22478928
  i32.const 0
  i32.store
  global.get $assembly/fmp4_mux/MuxState.seqNumber
  local.tee $0
  i32.const 1
  i32.add
  global.set $assembly/fmp4_mux/MuxState.seqNumber
  i32.const 22478932
  local.get $0
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $0
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  i32.const 22478920
  i32.const 268435456
  i32.store
  i32.const 24
  local.set $0
  i32.const -1
  local.set $6
  i32.const -1
  local.set $4
  local.get $8
  if
   i32.const 22478936
   i32.const 0
   i32.store
   i32.const 22478940
   i32.const 116
   i32.store8
   i32.const 22478941
   i32.const 114
   i32.store8
   i32.const 22478942
   i32.const 97
   i32.store8
   i32.const 22478943
   i32.const 102
   i32.store8
   i32.const 22478944
   i32.const 0
   i32.store
   i32.const 22478948
   i32.const 116
   i32.store8
   i32.const 22478949
   i32.const 102
   i32.store8
   i32.const 22478950
   i32.const 104
   i32.store8
   i32.const 22478951
   i32.const 100
   i32.store8
   i32.const 22478952
   i32.const 512
   i32.store
   i32.const 22478956
   i32.const 16777216
   i32.store
   i32.const 22478944
   i32.const 268435456
   i32.store
   i32.const 21295936
   i64.load
   local.set $3
   i32.const 22478960
   i32.const 0
   i32.store
   i32.const 22478964
   i32.const 116
   i32.store8
   i32.const 22478965
   i32.const 102
   i32.store8
   i32.const 22478966
   i32.const 100
   i32.store8
   i32.const 22478967
   i32.const 116
   i32.store8
   i32.const 22478968
   i32.const 1
   i32.store
   i32.const 22478972
   local.get $3
   i64.const 8
   i64.shr_u
   i64.const 71777214294589695
   i64.and
   local.get $3
   i64.const 71777214294589695
   i64.and
   i64.const 8
   i64.shl
   i64.or
   local.tee $12
   i64.const 16
   i64.shr_u
   i64.const 281470681808895
   i64.and
   local.get $12
   i64.const 281470681808895
   i64.and
   i64.const 16
   i64.shl
   i64.or
   i64.const 32
   i64.rotr
   i64.store
   i32.const 22478960
   i32.const 335544320
   i32.store
   i32.const 22478980
   i32.const 0
   i32.store
   i32.const 22478984
   i32.const 116
   i32.store8
   i32.const 22478985
   i32.const 114
   i32.store8
   i32.const 22478986
   i32.const 117
   i32.store8
   i32.const 22478987
   i32.const 110
   i32.store8
   i32.const 22478988
   i32.const 17760257
   i32.store
   i32.const 22478992
   local.get $11
   i32.const -16711936
   i32.and
   i32.const 8
   i32.rotl
   local.get $11
   i32.const 16711935
   i32.and
   i32.const 8
   i32.rotr
   i32.or
   i32.store
   i32.const 84
   local.set $6
   i32.const 22478996
   i32.const 0
   i32.store
   i32.const 88
   local.set $0
   global.get $assembly/ts_demux/DemuxState.lastVideoDur
   local.set $1
   loop $for-loop|0
    local.get $2
    local.get $11
    i32.lt_s
    if
     local.get $2
     i32.const 1
     i32.add
     local.get $11
     i32.lt_s
     if
      local.get $2
      i32.const 3
      i32.shl
      i32.const 21295944
      i32.add
      i64.load
      local.tee $12
      local.get $3
      i64.gt_u
      if
       local.get $12
       local.get $3
       i64.sub
       local.tee $12
       i64.const 90000
       i64.lt_u
       if
        local.get $12
        i32.wrap_i64
        local.tee $1
        global.set $assembly/ts_demux/DemuxState.lastVideoDur
       end
      end
     end
     local.get $2
     i32.const 2
     i32.shl
     i32.const 21320512
     i32.add
     i32.load
     local.set $10
     local.get $2
     i32.const 21328704
     i32.add
     i32.load8_u
     i32.const 0
     i32.ne
     local.set $13
     local.get $2
     i32.const 3
     i32.shl
     i32.const 21279552
     i32.add
     i64.load
     local.get $3
     i64.sub
     local.set $12
     local.get $0
     i32.const 22478912
     i32.add
     local.get $1
     i32.const -16711936
     i32.and
     i32.const 8
     i32.rotl
     local.get $1
     i32.const 16711935
     i32.and
     i32.const 8
     i32.rotr
     i32.or
     i32.store
     local.get $0
     i32.const 4
     i32.add
     local.tee $0
     i32.const 22478912
     i32.add
     local.get $10
     i32.const -16711936
     i32.and
     i32.const 8
     i32.rotl
     local.get $10
     i32.const 16711935
     i32.and
     i32.const 8
     i32.rotr
     i32.or
     i32.store
     local.get $0
     i32.const 4
     i32.add
     local.tee $0
     i32.const 22478912
     i32.add
     i32.const 2
     i32.const 257
     local.get $13
     select
     i32.store
     local.get $0
     i32.const 4
     i32.add
     local.tee $0
     i32.const 22478912
     i32.add
     local.get $12
     i32.wrap_i64
     i32.const 0
     local.get $12
     i64.const 900000
     i64.lt_s
     local.get $12
     i64.const -900000
     i64.gt_s
     i32.and
     select
     local.tee $10
     i32.const -16711936
     i32.and
     i32.const 8
     i32.rotl
     local.get $10
     i32.const 16711935
     i32.and
     i32.const 8
     i32.rotr
     i32.or
     i32.store
     local.get $0
     i32.const 4
     i32.add
     local.set $0
     local.get $3
     local.get $1
     i64.extend_i32_u
     i64.add
     local.set $3
     local.get $2
     i32.const 1
     i32.add
     local.set $2
     br $for-loop|0
    end
   end
   i32.const 22478980
   local.get $0
   i32.const 68
   i32.sub
   local.tee $1
   i32.const -16711936
   i32.and
   i32.const 8
   i32.rotl
   local.get $1
   i32.const 16711935
   i32.and
   i32.const 8
   i32.rotr
   i32.or
   i32.store
   i32.const 22478936
   local.get $0
   i32.const 24
   i32.sub
   local.tee $1
   i32.const -16711936
   i32.and
   i32.const 8
   i32.rotl
   local.get $1
   i32.const 16711935
   i32.and
   i32.const 8
   i32.rotr
   i32.or
   i32.store
  end
  local.get $5
  if
   local.get $0
   local.tee $1
   i32.const 22478912
   i32.add
   i32.const 0
   i32.store
   local.get $0
   i32.const 4
   i32.add
   local.tee $0
   i32.const 22478912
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
   i32.const 22478912
   i32.add
   local.tee $2
   i32.const 0
   i32.store
   local.get $0
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22478912
   i32.add
   local.tee $10
   i32.const 116
   i32.store8
   local.get $10
   i32.const 102
   i32.store8 offset=1
   local.get $10
   i32.const 104
   i32.store8 offset=2
   local.get $10
   i32.const 100
   i32.store8 offset=3
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22478912
   i32.add
   i32.const 512
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22478912
   i32.add
   i32.const 33554432
   i32.store
   local.get $2
   local.get $4
   i32.const 4
   i32.add
   local.tee $2
   local.get $0
   i32.sub
   local.tee $0
   i32.const -16711936
   i32.and
   i32.const 8
   i32.rotl
   local.get $0
   i32.const 16711935
   i32.and
   i32.const 8
   i32.rotr
   i32.or
   i32.store
   local.get $2
   i32.const 22478912
   i32.add
   local.tee $0
   i32.const 0
   i32.store
   local.get $2
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22478912
   i32.add
   local.tee $10
   i32.const 116
   i32.store8
   local.get $10
   i32.const 102
   i32.store8 offset=1
   local.get $10
   i32.const 100
   i32.store8 offset=2
   local.get $10
   i32.const 116
   i32.store8 offset=3
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22478912
   i32.add
   i32.const 1
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22478912
   i32.add
   global.get $assembly/ts_demux/DemuxState.hasAudioClock
   if (result i64)
    global.get $assembly/ts_demux/DemuxState.firstAudioTimeSamples
   else
    i32.const 21338944
    i64.load
    global.get $assembly/ts_demux/DemuxState.audioSampleRate
    i64.extend_i32_s
    i64.mul
    i64.const 90000
    i64.div_u
   end
   local.tee $3
   i64.const 8
   i64.shr_u
   i64.const 71777214294589695
   i64.and
   local.get $3
   i64.const 71777214294589695
   i64.and
   i64.const 8
   i64.shl
   i64.or
   local.tee $3
   i64.const 16
   i64.shr_u
   i64.const 281470681808895
   i64.and
   local.get $3
   i64.const 281470681808895
   i64.and
   i64.const 16
   i64.shl
   i64.or
   i64.const 32
   i64.rotr
   i64.store
   local.get $0
   local.get $4
   i32.const 8
   i32.add
   local.tee $10
   local.get $2
   i32.sub
   local.tee $0
   i32.const -16711936
   i32.and
   i32.const 8
   i32.rotl
   local.get $0
   i32.const 16711935
   i32.and
   i32.const 8
   i32.rotr
   i32.or
   i32.store
   local.get $10
   i32.const 22478912
   i32.add
   i32.const 0
   i32.store
   local.get $10
   i32.const 4
   i32.add
   local.tee $0
   i32.const 22478912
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
   i32.const 22478912
   i32.add
   i32.const 16973824
   i32.store
   local.get $0
   i32.const 4
   i32.add
   local.tee $0
   i32.const 22478912
   i32.add
   local.get $9
   i32.const -16711936
   i32.and
   i32.const 8
   i32.rotl
   local.get $9
   i32.const 16711935
   i32.and
   i32.const 8
   i32.rotr
   i32.or
   i32.store
   local.get $0
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22478912
   i32.add
   i32.const 0
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.set $0
   loop $for-loop|1
    local.get $7
    local.get $9
    i32.lt_s
    if
     local.get $0
     i32.const 22478912
     i32.add
     local.get $7
     i32.const 2
     i32.shl
     local.tee $2
     i32.const 21404480
     i32.add
     i32.load
     local.tee $11
     i32.const -16711936
     i32.and
     i32.const 8
     i32.rotl
     local.get $11
     i32.const 16711935
     i32.and
     i32.const 8
     i32.rotr
     i32.or
     i32.store
     local.get $0
     i32.const 4
     i32.add
     local.tee $0
     i32.const 22478912
     i32.add
     local.get $2
     i32.const 21388096
     i32.add
     i32.load
     local.tee $2
     i32.const -16711936
     i32.and
     i32.const 8
     i32.rotl
     local.get $2
     i32.const 16711935
     i32.and
     i32.const 8
     i32.rotr
     i32.or
     i32.store
     local.get $0
     i32.const 4
     i32.add
     local.set $0
     local.get $7
     i32.const 1
     i32.add
     local.set $7
     br $for-loop|1
    end
   end
   local.get $10
   i32.const 22478912
   i32.add
   local.get $0
   local.get $10
   i32.sub
   local.tee $2
   i32.const -16711936
   i32.and
   i32.const 8
   i32.rotl
   local.get $2
   i32.const 16711935
   i32.and
   i32.const 8
   i32.rotr
   i32.or
   i32.store
   local.get $1
   i32.const 22478912
   i32.add
   local.get $0
   local.get $1
   i32.sub
   local.tee $1
   i32.const -16711936
   i32.and
   i32.const 8
   i32.rotl
   local.get $1
   i32.const 16711935
   i32.and
   i32.const 8
   i32.rotr
   i32.or
   i32.store
  end
  i32.const 22478912
  local.get $0
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $0
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  global.get $assembly/ts_demux/DemuxState.videoMdatLen
  i32.const 0
  local.get $8
  select
  local.tee $1
  global.get $assembly/ts_demux/DemuxState.audioMdatLen
  i32.const 0
  local.get $5
  select
  local.tee $2
  i32.add
  local.tee $7
  i32.const 81920
  i32.add
  i32.const 16777216
  i32.gt_s
  local.get $0
  i32.const 8
  i32.add
  i32.const 81920
  i32.gt_s
  i32.or
  if
   global.get $assembly/ts_demux/DemuxState.errorFlags
   i32.const 64
   i32.or
   global.set $assembly/ts_demux/DemuxState.errorFlags
   i32.const 0
   global.set $assembly/fmp4_mux/MuxState.mediaLen
   i32.const 0
   global.set $assembly/fmp4_mux/MuxState.mediaOffset
   return
  end
  local.get $6
  i32.const 0
  i32.ge_s
  if
   local.get $6
   i32.const 22478912
   i32.add
   local.get $0
   i32.const 8
   i32.add
   local.tee $6
   i32.const -16711936
   i32.and
   i32.const 8
   i32.rotl
   local.get $6
   i32.const 16711935
   i32.and
   i32.const 8
   i32.rotr
   i32.or
   i32.store
  end
  local.get $4
  i32.const 0
  i32.ge_s
  if
   local.get $4
   i32.const 22478912
   i32.add
   local.get $0
   i32.const 8
   i32.add
   local.get $1
   i32.add
   local.tee $4
   i32.const -16711936
   i32.and
   i32.const 8
   i32.rotl
   local.get $4
   i32.const 16711935
   i32.and
   i32.const 8
   i32.rotr
   i32.or
   i32.store
  end
  i32.const 22560824
  local.get $7
  i32.const 8
  i32.add
  local.tee $4
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $4
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  i32.const 22560828
  i32.const 109
  i32.store8
  i32.const 22560829
  i32.const 100
  i32.store8
  i32.const 22560830
  i32.const 97
  i32.store8
  i32.const 22560831
  i32.const 116
  i32.store8
  local.get $2
  i32.const 0
  i32.gt_s
  i32.const 0
  local.get $5
  select
  if
   local.get $1
   i32.const 22560832
   i32.add
   i32.const 21422144
   local.get $2
   memory.copy
  end
  i32.const 81912
  local.get $0
  i32.sub
  local.tee $1
  i32.const 0
  i32.gt_s
  if
   local.get $1
   i32.const 22478912
   i32.add
   i32.const 22478912
   local.get $0
   memory.copy
  end
  local.get $1
  global.set $assembly/fmp4_mux/MuxState.mediaOffset
  local.get $0
  i32.const 8
  i32.add
  local.get $7
  i32.add
  global.set $assembly/fmp4_mux/MuxState.mediaLen
 )
 (func $assembly/fmp4_mux/buildInitSegmentZeroAlloc (param $0 i32) (param $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  i32.const 22470720
  i32.const 0
  i32.store
  i32.const 22470724
  i32.const 102
  i32.store8
  i32.const 22470725
  i32.const 116
  i32.store8
  i32.const 22470726
  i32.const 121
  i32.store8
  i32.const 22470727
  i32.const 112
  i32.store8
  i32.const 22470728
  i32.const 105
  i32.store8
  i32.const 22470729
  i32.const 115
  i32.store8
  i32.const 22470730
  i32.const 111
  i32.store8
  i32.const 22470731
  i32.const 53
  i32.store8
  i32.const 22470732
  i32.const 16777216
  i32.store
  i32.const 22470736
  i32.const 105
  i32.store8
  i32.const 22470737
  i32.const 115
  i32.store8
  i32.const 22470738
  i32.const 111
  i32.store8
  i32.const 22470739
  i32.const 53
  i32.store8
  local.get $0
  if
   i32.const 22470740
   i32.const 97
   i32.store8
   i32.const 22470741
   i32.const 118
   i32.store8
   i32.const 22470742
   i32.const 99
   i32.store8
  else
   i32.const 22470740
   i32.const 109
   i32.store8
   i32.const 22470741
   i32.const 112
   i32.store8
   i32.const 22470742
   i32.const 52
   i32.store8
  end
  i32.const 22470743
  i32.const 49
  i32.store8
  i32.const 22470720
  i32.const 402653184
  i32.store
  i32.const 22470744
  i32.const 0
  i32.store
  i32.const 22470748
  i32.const 109
  i32.store8
  i32.const 22470749
  i32.const 111
  i32.store8
  i32.const 22470750
  i32.const 111
  i32.store8
  i32.const 22470751
  i32.const 118
  i32.store8
  i32.const 22470752
  i32.const 0
  i32.store
  i32.const 22470756
  i32.const 109
  i32.store8
  i32.const 22470757
  i32.const 118
  i32.store8
  i32.const 22470758
  i32.const 104
  i32.store8
  i32.const 22470759
  i32.const 100
  i32.store8
  i32.const 22470760
  i32.const 0
  i32.store
  i32.const 22470764
  i32.const 0
  i32.store
  i32.const 22470768
  i32.const 0
  i32.store
  i32.const 22470772
  i32.const -402456576
  i32.store
  i32.const 22470776
  i32.const 0
  i32.store
  i32.const 22470780
  i32.const 256
  i32.store
  i32.const 22470784
  i32.const 1
  i32.store16
  i32.const 22470786
  i32.const 0
  i32.const 10
  memory.fill
  i32.const 22470796
  i32.const 256
  i32.store
  i32.const 22470800
  i32.const 0
  i32.store
  i32.const 22470804
  i32.const 0
  i32.store
  i32.const 22470808
  i32.const 0
  i32.store
  i32.const 22470812
  i32.const 256
  i32.store
  i32.const 22470816
  i32.const 0
  i32.store
  i32.const 22470820
  i32.const 0
  i32.store
  i32.const 22470824
  i32.const 0
  i32.store
  i32.const 22470828
  i32.const 64
  i32.store
  i32.const 22470832
  i32.const 0
  i32.const 24
  memory.fill
  i32.const 22470856
  i32.const 50331648
  i32.store
  i32.const 22470752
  i32.const 1811939328
  i32.store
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
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $3
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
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
   i32.const 22470720
   i32.add
   local.tee $6
   i32.const 0
   i32.store
   local.get $2
   i32.const 4
   i32.add
   local.tee $5
   i32.const 22470720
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
   local.tee $4
   i32.const 22470720
   i32.add
   i32.const 0
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22470720
   i32.add
   i32.const 16777216
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22470720
   i32.add
   i32.const 16777216
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22470720
   i32.add
   i32.const 0
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22470720
   i32.add
   i32.const 0
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22470720
   i32.add
   i32.const 256
   i32.store
   local.get $6
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   local.get $2
   i32.sub
   local.tee $2
   i32.const -16711936
   i32.and
   i32.const 8
   i32.rotl
   local.get $2
   i32.const 16711935
   i32.and
   i32.const 8
   i32.rotr
   i32.or
   i32.store
   local.get $4
   local.set $2
  end
  local.get $1
  if
   local.get $2
   i32.const 22470720
   i32.add
   local.tee $6
   i32.const 0
   i32.store
   local.get $2
   i32.const 4
   i32.add
   local.tee $5
   i32.const 22470720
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
   local.tee $4
   i32.const 22470720
   i32.add
   i32.const 0
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22470720
   i32.add
   i32.const 33554432
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22470720
   i32.add
   i32.const 16777216
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22470720
   i32.add
   i32.const 0
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22470720
   i32.add
   i32.const 0
   i32.store
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   i32.const 22470720
   i32.add
   i32.const 256
   i32.store
   local.get $6
   local.get $4
   i32.const 4
   i32.add
   local.tee $4
   local.get $2
   i32.sub
   local.tee $2
   i32.const -16711936
   i32.and
   i32.const 8
   i32.rotl
   local.get $2
   i32.const 16711935
   i32.and
   i32.const 8
   i32.rotr
   i32.or
   i32.store
   local.get $4
   local.set $2
  end
  local.get $3
  i32.const 22470720
  i32.add
  local.get $2
  local.get $3
  i32.sub
  local.tee $3
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $3
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  i32.const 22470744
  local.get $2
  i32.const 24
  i32.sub
  local.tee $3
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $3
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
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
 (func $assembly/ts_demux/processVideoPacket (param $0 i32) (param $1 i32) (param $2 i32)
  (local $3 i32)
  local.get $2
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
  local.get $1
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
    local.get $0
    i32.const 36864
    i32.add
    local.get $1
    i32.const 9
    global.get $assembly/ts_demux/DemuxState.videoHdrLen
    i32.sub
    local.tee $2
    local.get $1
    local.get $2
    i32.lt_s
    select
    local.tee $2
    memory.copy
    global.get $assembly/ts_demux/DemuxState.videoHdrLen
    local.get $2
    i32.add
    global.set $assembly/ts_demux/DemuxState.videoHdrLen
    local.get $0
    local.get $2
    i32.add
    local.set $0
    local.get $1
    local.get $2
    i32.sub
    local.set $1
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
      return
     end
     i32.const 21271048
     i32.load8_u
     i32.const 9
     i32.add
     local.set $2
     i32.const 21271045
     i32.load8_u
     i32.const 21271044
     i32.load8_u
     i32.const 8
     i32.shl
     i32.or
     local.tee $3
     if
      local.get $2
      local.get $3
      i32.const 6
      i32.add
      local.tee $3
      local.get $2
      local.get $3
      i32.lt_s
      select
      local.set $2
     end
     i32.const 320
     local.get $2
     local.get $2
     i32.const 320
     i32.ge_s
     select
     global.set $assembly/ts_demux/DemuxState.videoHdrTarget
    end
   end
   local.get $1
   i32.const 0
   i32.gt_s
   i32.const 0
   global.get $assembly/ts_demux/DemuxState.collectingVideoHdr
   select
   if
    local.get $1
    global.get $assembly/ts_demux/DemuxState.videoHdrTarget
    global.get $assembly/ts_demux/DemuxState.videoHdrLen
    i32.sub
    local.tee $2
    local.get $1
    local.get $2
    i32.lt_s
    select
    local.tee $2
    i32.const 0
    i32.gt_s
    if
     global.get $assembly/ts_demux/DemuxState.videoHdrLen
     i32.const 21271040
     i32.add
     local.get $0
     i32.const 36864
     i32.add
     local.get $2
     memory.copy
     global.get $assembly/ts_demux/DemuxState.videoHdrLen
     local.get $2
     i32.add
     global.set $assembly/ts_demux/DemuxState.videoHdrLen
     local.get $1
     local.get $2
     i32.sub
     local.set $1
     local.get $0
     local.get $2
     i32.add
     local.set $0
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
  local.get $1
  i32.const 0
  i32.gt_s
  local.tee $2
  i32.const 0
  i32.const 0
  global.get $assembly/ts_demux/DemuxState.curAuActive
  global.get $assembly/ts_demux/DemuxState.collectingVideoHdr
  select
  select
  if
   local.get $0
   i32.const 36864
   i32.add
   local.set $0
   local.get $2
   if
    block $while-break|0
     i32.const 4194304
     global.get $assembly/ts_demux/DemuxState.videoPesLen
     i32.sub
     local.get $1
     i32.lt_s
     if
      global.get $assembly/ts_demux/DemuxState.errorFlags
      i32.const 2
      i32.or
      global.set $assembly/ts_demux/DemuxState.errorFlags
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.videoPesLen
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.auScanPos
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.curAuHasAnyNal
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.curAuHasVcl
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.curAuHasPts
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.curAuHasDts
      i32.const 1
      global.set $assembly/ts_demux/DemuxState.curAuActive
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.auNalCount
      i32.const -1
      global.set $assembly/ts_demux/DemuxState.curAuNalStart
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.auNalOverflowed
      i32.const 0
      global.set $assembly/ts_demux/DemuxState.auLastRecordedEnd
      local.get $1
      i32.const 4194304
      i32.gt_s
      if
       local.get $1
       i32.const 4194304
       i32.sub
       local.get $0
       i32.add
       local.set $0
       i32.const 4194304
       local.set $1
      end
      i32.const 16814080
      local.get $0
      local.get $1
      memory.copy
      local.get $1
      global.set $assembly/ts_demux/DemuxState.videoPesLen
      call $assembly/ts_demux/scanAndSplitVideoAu
      br $while-break|0
     end
     global.get $assembly/ts_demux/DemuxState.videoPesLen
     i32.const 16814080
     i32.add
     local.get $0
     local.get $1
     memory.copy
     global.get $assembly/ts_demux/DemuxState.videoPesLen
     local.get $1
     i32.add
     global.set $assembly/ts_demux/DemuxState.videoPesLen
     call $assembly/ts_demux/scanAndSplitVideoAu
    end
   end
  end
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
  global.get $assembly/ts_demux/DemuxState.expectedAudioSamples
  global.set $assembly/ts_demux/DemuxState.firstAudioTimeSamples
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.lastVideoCc
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.lastAudioCc
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.psiLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.psiTarget
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.psiPid
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuActive
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasAnyNal
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasVcl
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasPts
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasDts
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.curAuPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.curAuDts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesHasPts
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesHasDts
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesDts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesUsed
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.sawAudInSegment
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auScanPos
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auNalCount
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.curAuNalStart
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auNalOverflowed
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auLastRecordedEnd
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.collectingVideoHdr
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.videoHdrLen
  i32.const 9
  global.set $assembly/ts_demux/DemuxState.videoHdrTarget
  loop $while-continue|0
   local.get $1
   i32.const 188
   i32.add
   local.get $0
   i32.le_s
   if
    local.get $1
    i32.const 36864
    i32.add
    local.tee $2
    i32.load8_u
    i32.const 71
    i32.ne
    if
     local.get $1
     i32.const 1
     i32.add
     local.set $1
     br $while-continue|0
    end
    local.get $1
    i32.const 188
    i32.add
    local.get $0
    i32.lt_s
    if (result i32)
     local.get $2
     i32.load8_u offset=188
     i32.const 71
     i32.ne
    else
     i32.const 0
    end
    if
     local.get $1
     i32.const 1
     i32.add
     local.set $1
     br $while-continue|0
    end
    global.get $assembly/ts_demux/DemuxState.processedPackets
    i32.const 1
    i32.add
    global.set $assembly/ts_demux/DemuxState.processedPackets
    local.get $2
    i32.load8_u offset=1
    local.tee $7
    i32.const 128
    i32.and
    if
     global.get $assembly/ts_demux/DemuxState.errorFlags
     i32.const 128
     i32.or
     global.set $assembly/ts_demux/DemuxState.errorFlags
     local.get $1
     i32.const 188
     i32.add
     local.set $1
     br $while-continue|0
    end
    local.get $2
    i32.load8_u offset=2
    local.get $7
    i32.const 31
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.set $6
    local.get $1
    i32.const 4
    i32.add
    local.set $3
    i32.const 0
    local.set $5
    local.get $2
    i32.load8_u offset=3
    local.tee $4
    i32.const 4
    i32.shr_u
    i32.const 3
    i32.and
    local.tee $8
    i32.const 1
    i32.and
    local.get $1
    i32.const 188
    i32.add
    local.tee $2
    local.get $8
    i32.const 2
    i32.and
    if
     local.get $2
     local.get $3
     i32.le_s
     if
      local.get $2
      local.set $1
      br $while-continue|0
     end
     local.get $3
     i32.const 36864
     i32.add
     i32.load8_u
     local.tee $8
     i32.const 0
     i32.ne
     local.get $3
     i32.const 1
     i32.add
     local.get $2
     i32.lt_s
     i32.and
     if (result i32)
      local.get $3
      i32.const 36865
      i32.add
      i32.load8_u
      i32.const 128
      i32.and
      i32.const 0
      i32.ne
     else
      i32.const 0
     end
     local.set $5
     local.get $3
     local.get $8
     i32.const 1
     i32.add
     i32.add
     local.set $3
    end
    local.get $3
    i32.gt_s
    i32.and
    local.get $6
    i32.const 8191
    i32.ne
    i32.and
    if
     local.get $7
     i32.const 64
     i32.and
     i32.const 0
     i32.ne
     local.set $7
     local.get $4
     i32.const 15
     i32.and
     local.set $4
     local.get $2
     local.get $3
     i32.sub
     local.set $8
     local.get $6
     global.get $assembly/ts_demux/DemuxState.videoPid
     i32.eq
     if
      local.get $5
      i32.eqz
      global.get $assembly/ts_demux/DemuxState.lastVideoCc
      i32.const 0
      i32.ge_s
      i32.and
      if
       local.get $4
       global.get $assembly/ts_demux/DemuxState.lastVideoCc
       i32.eq
       if
        local.get $1
        i32.const 188
        i32.add
        local.set $1
        br $while-continue|0
       end
       local.get $4
       global.get $assembly/ts_demux/DemuxState.lastVideoCc
       i32.const 1
       i32.add
       i32.const 15
       i32.and
       i32.ne
       if
        global.get $assembly/ts_demux/DemuxState.errorFlags
        i32.const 128
        i32.or
        global.set $assembly/ts_demux/DemuxState.errorFlags
       end
      end
      local.get $4
      global.set $assembly/ts_demux/DemuxState.lastVideoCc
      local.get $3
      local.get $8
      local.get $7
      call $assembly/ts_demux/processVideoPacket
     else
      local.get $6
      global.get $assembly/ts_demux/DemuxState.audioPid
      i32.eq
      if
       local.get $5
       i32.eqz
       global.get $assembly/ts_demux/DemuxState.lastAudioCc
       i32.const 0
       i32.ge_s
       i32.and
       if
        local.get $4
        global.get $assembly/ts_demux/DemuxState.lastAudioCc
        i32.eq
        if
         local.get $1
         i32.const 188
         i32.add
         local.set $1
         br $while-continue|0
        end
        local.get $4
        global.get $assembly/ts_demux/DemuxState.lastAudioCc
        i32.const 1
        i32.add
        i32.const 15
        i32.and
        i32.ne
        if
         global.get $assembly/ts_demux/DemuxState.errorFlags
         i32.const 128
         i32.or
         global.set $assembly/ts_demux/DemuxState.errorFlags
        end
       end
       local.get $4
       global.set $assembly/ts_demux/DemuxState.lastAudioCc
       global.get $assembly/ts_demux/DemuxState.audioPesLen
       i32.const 0
       i32.gt_s
       local.get $7
       i32.and
       if
        call $assembly/ts_demux/flushAudioPes
       end
       global.get $assembly/ts_demux/DemuxState.audioPesLen
       local.get $8
       i32.add
       local.tee $2
       i32.const 262144
       i32.le_s
       if
        global.get $assembly/ts_demux/DemuxState.audioPesLen
        i32.const 21008384
        i32.add
        local.get $3
        i32.const 36864
        i32.add
        local.get $8
        memory.copy
        local.get $2
        global.set $assembly/ts_demux/DemuxState.audioPesLen
       end
      else
       local.get $6
       if
        local.get $6
        global.get $assembly/ts_demux/DemuxState.pmtPid
        i32.eq
        if
         local.get $6
         local.get $3
         local.get $2
         local.get $7
         i32.const 0
         call $assembly/ts_demux/processPsiPacket
        end
       else
        local.get $6
        local.get $3
        local.get $2
        local.get $7
        i32.const 1
        call $assembly/ts_demux/processPsiPacket
       end
      end
     end
    end
    local.get $1
    i32.const 188
    i32.add
    local.set $1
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
   global.get $assembly/ts_demux/DemuxState.videoPesLen
   call $assembly/ts_demux/flushVideoPes
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.videoPesLen
   i32.const 0
   global.set $assembly/ts_demux/DemuxState.auScanPos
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
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i64)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  (local $11 i32)
  (local $12 i32)
  (local $13 i32)
  (local $14 i32)
  (local $15 i32)
  (local $16 i32)
  (local $17 i32)
  (local $18 i64)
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
  global.get $assembly/ts_demux/DemuxState.expectedAudioSamples
  global.set $assembly/ts_demux/DemuxState.firstAudioTimeSamples
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.lastVideoCc
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.lastAudioCc
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.psiLen
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.psiTarget
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.psiPid
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuActive
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasAnyNal
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasVcl
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasPts
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.curAuHasDts
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.curAuPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.curAuDts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesHasPts
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesHasDts
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesPts90k
  i64.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesDts90k
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.pendingPesUsed
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.sawAudInSegment
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auScanPos
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auNalCount
  i32.const -1
  global.set $assembly/ts_demux/DemuxState.curAuNalStart
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auNalOverflowed
  i32.const 0
  global.set $assembly/ts_demux/DemuxState.auLastRecordedEnd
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
  local.set $7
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
   local.tee $14
   local.set $3
   i32.const 36869
   i32.load8_u
   local.tee $1
   i32.const 16
   i32.and
   i32.const 0
   i32.ne
   i32.const 36867
   i32.load8_u
   local.tee $10
   i32.const 4
   i32.ge_u
   i32.and
   if
    local.get $0
    local.get $3
    i32.const 10
    i32.add
    local.tee $2
    local.get $0
    local.get $2
    i32.lt_s
    select
    local.set $3
   end
   local.get $10
   i32.const 3
   i32.ge_u
   if
    local.get $14
    i32.const 14
    i32.ge_s
    i32.const 0
    local.get $1
    i32.const 64
    i32.and
    select
    if (result i32)
     i32.const 4
     local.get $10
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
      i32.const 36874
      i32.load
      local.tee $2
      i32.const -16711936
      i32.and
      i32.const 8
      i32.rotl
      local.get $2
      i32.const 16711935
      i32.and
      i32.const 8
      i32.rotr
      i32.or
     end
     local.tee $2
     local.get $2
     i32.const 4
     i32.lt_s
     select
     i32.const 10
     i32.add
    else
     i32.const 10
    end
    local.set $8
    local.get $1
    i32.const 128
    i32.and
    i32.const 0
    i32.ne
    local.set $4
    loop $while-continue|0
     local.get $8
     i32.const 10
     i32.add
     local.get $14
     i32.le_s
     if
      block $while-break|0
       local.get $8
       i32.const 36864
       i32.add
       i32.load8_u
       local.tee $1
       i32.eqz
       br_if $while-break|0
       local.get $8
       i32.const 36865
       i32.add
       i32.load8_u
       local.get $8
       i32.const 36866
       i32.add
       i32.load8_u
       local.set $6
       local.get $8
       i32.const 36867
       i32.add
       i32.load8_u
       local.set $9
       local.get $8
       i32.const 36873
       i32.add
       i32.load8_u
       local.set $13
       local.get $10
       i32.const 4
       i32.ge_u
       if (result i32)
        local.get $8
        i32.const 36868
        i32.add
        local.tee $5
        i32.load8_u offset=3
        i32.const 127
        i32.and
        local.get $5
        i32.load8_u
        i32.const 127
        i32.and
        i32.const 21
        i32.shl
        local.get $5
        i32.load8_u offset=1
        i32.const 127
        i32.and
        i32.const 14
        i32.shl
        i32.or
        local.get $5
        i32.load8_u offset=2
        i32.const 127
        i32.and
        i32.const 7
        i32.shl
        i32.or
        i32.or
       else
        local.get $8
        i32.const 36868
        i32.add
        i32.load
        local.tee $5
        i32.const -16711936
        i32.and
        i32.const 8
        i32.rotl
        local.get $5
        i32.const 16711935
        i32.and
        i32.const 8
        i32.rotr
        i32.or
       end
       local.tee $5
       local.get $8
       i32.const 10
       i32.add
       i32.add
       local.get $14
       i32.gt_s
       local.get $5
       i32.const 0
       i32.le_s
       i32.or
       br_if $while-break|0
       i32.const 82
       i32.eq
       local.get $1
       i32.const 80
       i32.eq
       i32.and
       local.get $6
       i32.const 73
       i32.eq
       i32.and
       local.get $9
       i32.const 86
       i32.eq
       i32.and
       local.get $5
       i32.const 53
       i32.ge_s
       i32.and
       if
        local.get $8
        i32.const 36874
        i32.add
        local.set $9
        local.get $5
        local.set $1
        i32.const 0
        local.set $11
        local.get $4
        if (result i32)
         local.get $4
        else
         local.get $13
         i32.const 2
         i32.and
         i32.const 0
         i32.ne
         local.get $10
         i32.const 4
         i32.ge_u
         i32.and
        end
        local.tee $6
        if
         global.get $assembly/arena/Arena.current
         local.set $11
         global.get $assembly/arena/Arena.current
         i32.const 7
         i32.add
         i32.const -8
         i32.and
         local.tee $9
         i32.const 512
         local.get $5
         local.get $5
         i32.const 512
         i32.ge_s
         select
         local.tee $15
         i32.add
         local.tee $1
         i32.const 35840
         i32.gt_u
         if
          unreachable
         end
         local.get $8
         i32.const 36874
         i32.add
         local.set $17
         local.get $1
         global.set $assembly/arena/Arena.current
         i32.const 0
         local.set $1
         i32.const 0
         local.set $2
         loop $while-continue|01
          local.get $1
          local.get $15
          i32.lt_s
          local.get $2
          local.get $5
          i32.lt_s
          i32.and
          if
           local.get $1
           local.get $9
           i32.add
           local.get $2
           local.get $17
           i32.add
           i32.load8_u
           local.tee $13
           i32.store8
           local.get $1
           i32.const 1
           i32.add
           local.set $1
           local.get $2
           i32.const 1
           i32.add
           local.tee $16
           local.get $2
           i32.const 2
           i32.add
           local.get $13
           i32.const 255
           i32.eq
           local.get $5
           local.get $16
           i32.gt_s
           i32.and
           if (result i32)
            local.get $16
            local.get $17
            i32.add
            i32.load8_u
           else
            i32.const 1
           end
           select
           local.set $2
           br $while-continue|01
          end
         end
        end
        local.get $1
        i32.const 53
        i32.ge_s
        if (result i32)
         local.get $1
         i32.const 45
         i32.lt_s
         if (result i32)
          i32.const 0
         else
          i32.const 0
          local.set $1
          block $__inlined_func$assembly/ts_demux/memBytesEqual$5 (result i32)
           loop $while-continue|02
            local.get $1
            i32.const 8
            i32.add
            local.tee $2
            i32.const 45
            i32.le_s
            if
             i32.const 0
             local.get $1
             local.get $9
             i32.add
             i64.load
             local.get $1
             i32.const 39256128
             i32.add
             i64.load
             i64.ne
             br_if $__inlined_func$assembly/ts_demux/memBytesEqual$5
             drop
             local.get $2
             local.set $1
             br $while-continue|02
            end
           end
           loop $while-continue|1
            local.get $1
            i32.const 45
            i32.lt_s
            if
             i32.const 0
             local.get $1
             local.get $9
             i32.add
             i32.load8_u
             local.get $1
             i32.const 39256128
             i32.add
             i32.load8_u
             i32.ne
             br_if $__inlined_func$assembly/ts_demux/memBytesEqual$5
             drop
             local.get $1
             i32.const 1
             i32.add
             local.set $1
             br $while-continue|1
            end
           end
           i32.const 1
          end
         end
        else
         i32.const 0
        end
        if
         local.get $9
         i64.load offset=45
         local.tee $7
         i64.const 8
         i64.shr_u
         i64.const 71777214294589695
         i64.and
         local.get $7
         i64.const 71777214294589695
         i64.and
         i64.const 8
         i64.shl
         i64.or
         local.tee $7
         i64.const 16
         i64.shr_u
         i64.const 281470681808895
         i64.and
         local.get $7
         i64.const 281470681808895
         i64.and
         i64.const 16
         i64.shl
         i64.or
         i64.const 32
         i64.rotr
         i64.const 8589934591
         i64.and
         local.set $7
         block $__inlined_func$assembly/ts_demux/unwrapPts90k$11 (result i64)
          global.get $assembly/ts_demux/DemuxState.hasPtsEpoch
          i32.eqz
          if
           i32.const 1
           global.set $assembly/ts_demux/DemuxState.hasPtsEpoch
           i64.const 0
           global.set $assembly/ts_demux/DemuxState.ptsWrapEpoch
           local.get $7
           global.set $assembly/ts_demux/DemuxState.lastRawPts90k
           local.get $7
           br $__inlined_func$assembly/ts_demux/unwrapPts90k$11
          end
          local.get $7
          global.get $assembly/ts_demux/DemuxState.lastRawPts90k
          i64.sub
          local.tee $18
          i64.const -4294967296
          i64.lt_s
          if
           global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
           i64.const 8589934592
           i64.add
           global.set $assembly/ts_demux/DemuxState.ptsWrapEpoch
           local.get $7
           global.set $assembly/ts_demux/DemuxState.lastRawPts90k
           global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
           local.get $7
           i64.add
           br $__inlined_func$assembly/ts_demux/unwrapPts90k$11
          end
          global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
          i64.const 8589934592
          i64.sub
          local.get $7
          i64.add
          local.get $18
          i64.const 4294967296
          i64.gt_s
          global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
          i64.const 8589934592
          i64.ge_u
          i32.and
          br_if $__inlined_func$assembly/ts_demux/unwrapPts90k$11
          drop
          local.get $18
          i64.const -900000
          i64.lt_s
          local.get $18
          i64.const 0
          i64.ge_s
          i32.or
          if
           local.get $7
           global.set $assembly/ts_demux/DemuxState.lastRawPts90k
          end
          global.get $assembly/ts_demux/DemuxState.ptsWrapEpoch
          local.get $7
          i64.add
         end
         local.set $7
         i32.const 1
         local.set $12
         local.get $6
         if
          local.get $11
          global.set $assembly/arena/Arena.current
         end
         br $while-break|0
        end
        local.get $6
        if
         local.get $11
         global.set $assembly/arena/Arena.current
        end
       end
       local.get $8
       local.get $5
       i32.const 10
       i32.add
       i32.add
       local.set $8
       br $while-continue|0
      end
     end
    end
   end
  end
  local.get $0
  local.get $3
  i32.gt_s
  global.get $assembly/ts_demux/DemuxState.adtsCarryLen
  i32.const 0
  i32.gt_s
  i32.and
  if
   local.get $0
   local.get $3
   i32.sub
   local.tee $1
   i32.const 8192
   global.get $assembly/ts_demux/DemuxState.adtsCarryLen
   local.tee $2
   i32.sub
   local.tee $4
   local.get $1
   local.get $4
   i32.lt_s
   select
   local.tee $4
   i32.const 0
   i32.gt_s
   if
    local.get $2
    i32.const 21271360
    i32.add
    local.get $3
    i32.const 36864
    i32.add
    local.get $4
    memory.copy
   end
   i32.const 21271360
   i32.const 0
   local.get $2
   local.get $4
   i32.add
   local.tee $5
   local.get $7
   local.get $12
   local.get $2
   call $assembly/ts_demux/scanAdtsFrames
   local.tee $6
   local.get $2
   i32.ge_s
   if
    i32.const 0
    global.set $assembly/ts_demux/DemuxState.adtsCarryLen
    local.get $3
    local.get $6
    local.get $2
    i32.sub
    i32.add
    local.set $3
    i32.const 0
    local.set $12
   else
    local.get $1
    local.get $4
    i32.eq
    local.get $5
    local.get $6
    i32.sub
    local.tee $1
    i32.const 8192
    i32.le_s
    i32.and
    if
     local.get $1
     i32.const 0
     i32.gt_s
     local.get $6
     i32.const 0
     i32.gt_s
     i32.and
     if
      i32.const 21271360
      local.get $6
      i32.const 21271360
      i32.add
      local.get $1
      memory.copy
     end
     local.get $1
     global.set $assembly/ts_demux/DemuxState.adtsCarryLen
     return
    else
     i32.const 0
     global.set $assembly/ts_demux/DemuxState.adtsCarryLen
    end
   end
  end
  i32.const 5
  global.set $~argumentsLength
  local.get $0
  i32.const 36864
  local.get $3
  local.get $0
  local.get $7
  local.get $12
  call $assembly/ts_demux/scanAdtsFrames@varargs
  local.tee $0
  i32.sub
  local.tee $1
  i32.const 8192
  i32.le_s
  local.get $1
  i32.const 0
  i32.gt_s
  i32.and
  global.get $assembly/ts_demux/DemuxState.audioSampleCount
  i32.const 4096
  i32.lt_s
  i32.and
  global.get $assembly/ts_demux/DemuxState.audioMdatLen
  i32.const 1048576
  i32.lt_s
  i32.and
  if (result i32)
   local.get $1
   i32.const 7
   i32.lt_s
   if (result i32)
    i32.const 1
   else
    local.get $0
    i32.const 36864
    i32.add
    i32.load8_u
    i32.const 255
    i32.eq
   end
  else
   i32.const 0
  end
  if
   i32.const 21271360
   local.get $0
   i32.const 36864
   i32.add
   local.get $1
   memory.copy
   local.get $1
   global.set $assembly/ts_demux/DemuxState.adtsCarryLen
  end
 )
 (func $assembly/index/secure_wipe
  i32.const 1024
  i32.const 0
  i32.const 39255104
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
  global.set $assembly/fmp4_mux/MuxState.mediaOffset
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initBuilt
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initHasVideo
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initHasAudio
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.trackAdded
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
  global.set $assembly/fmp4_mux/MuxState.mediaOffset
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initBuilt
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initHasVideo
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.initHasAudio
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.trackAdded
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
  i32.const 21421888
 )
 (func $assembly/index/getSpectrumInPtr (result i32)
  i32.const 21420864
 )
 (func $assembly/index/getParamOutPtr (result i32)
  i32.const 2048
 )
 (func $assembly/index/getParamInPtr (result i32)
  i32.const 1024
 )
 (func $assembly/index/getMediaSegmentPtr (result i32)
  global.get $assembly/fmp4_mux/MuxState.mediaOffset
  i32.const 22478912
  i32.add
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
  i32.const 22470720
 )
 (func $assembly/index/getInitSegmentLen (result i32)
  i32.const 2052
  i32.load
 )
 (func $assembly/index/finalizeRemux (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i64)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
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
  local.tee $1
  i32.eqz
  if
   local.get $1
   local.set $0
  end
  global.get $assembly/ts_demux/DemuxState.audioSampleCount
  i32.const 0
  i32.gt_s
  local.set $4
  i32.const 0
  global.set $assembly/fmp4_mux/MuxState.trackAdded
  global.get $assembly/fmp4_mux/MuxState.initBuilt
  if
   global.get $assembly/fmp4_mux/MuxState.initHasAudio
   local.get $4
   global.get $assembly/fmp4_mux/MuxState.initHasAudio
   select
   local.set $3
   global.get $assembly/fmp4_mux/MuxState.initHasVideo
   global.get $assembly/fmp4_mux/MuxState.initHasVideo
   local.get $0
   global.get $assembly/fmp4_mux/MuxState.initHasVideo
   select
   local.tee $5
   i32.const 0
   i32.ne
   i32.ne
   local.tee $1
   i32.eqz
   if
    local.get $3
    global.get $assembly/fmp4_mux/MuxState.initHasAudio
    i32.ne
    local.set $1
   end
   local.get $1
   global.set $assembly/fmp4_mux/MuxState.trackAdded
   i32.const 1
   local.get $4
   local.get $0
   select
   i32.const 0
   i32.const 1
   local.get $1
   global.get $assembly/ts_demux/DemuxState.initDirty
   select
   select
   if (result i32)
    local.get $5
    local.get $3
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
    i32.const 0
    global.set $assembly/fmp4_mux/MuxState.mediaOffset
   end
  end
  global.get $assembly/fmp4_mux/MuxState.mediaLen
  i32.const 0
  i32.gt_s
  local.set $1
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
  local.set $2
  local.get $0
  if (result i64)
   i32.const 21295936
   i64.load
  else
   local.get $4
   if (result i64)
    i32.const 21338944
    i64.load
   else
    local.get $2
   end
  end
  local.set $2
  i32.const 2048
  local.get $1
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
  i32.const 2100
  global.get $assembly/ts_demux/DemuxState.errorFlags
  i32.store
  i32.const 2104
  global.get $assembly/ts_demux/DemuxState.lastPts90k
  f64.convert_i64_u
  f64.const 90
  f64.div
  f64.store
  i32.const 2112
  local.get $2
  f64.convert_i64_u
  f64.const 90
  f64.div
  f64.store
  i32.const 2120
  global.get $assembly/fmp4_mux/MuxState.initHasVideo
  i32.const 0
  i32.ne
  i32.const 2
  i32.const 0
  global.get $assembly/fmp4_mux/MuxState.initHasAudio
  select
  i32.or
  i32.const 4
  i32.const 0
  global.get $assembly/fmp4_mux/MuxState.trackAdded
  select
  i32.or
  i32.store
  local.get $1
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
  (local $3 i32)
  (local $4 f32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 f32)
  (local $9 i32)
  i32.const 1024
  local.get $0
  local.get $0
  i32.const 1024
  i32.ge_s
  select
  local.tee $6
  i32.const 0
  i32.le_s
  i32.const 64
  local.get $1
  local.get $1
  i32.const 64
  i32.ge_s
  select
  local.tee $5
  i32.const 0
  i32.le_s
  i32.or
  if
   return
  end
  i32.const 1
  local.get $6
  i32.const 3
  i32.mul
  i32.const 4
  i32.div_s
  local.tee $0
  local.get $0
  i32.const 0
  i32.le_s
  select
  local.set $7
  i32.const 0
  local.set $1
  loop $for-loop|0
   local.get $1
   local.get $5
   i32.lt_s
   if
    local.get $1
    local.get $7
    i32.mul
    local.get $5
    i32.div_s
    local.tee $0
    i32.const 1
    i32.add
    local.tee $2
    local.get $1
    i32.const 1
    i32.add
    local.get $7
    i32.mul
    local.get $5
    i32.div_s
    local.tee $3
    local.get $2
    local.get $3
    i32.gt_s
    select
    local.set $9
    i32.const 0
    local.set $3
    i32.const 0
    local.set $2
    loop $for-loop|1
     local.get $0
     local.get $6
     i32.lt_s
     local.get $0
     local.get $9
     i32.lt_s
     i32.and
     if
      local.get $3
      local.get $0
      i32.const 21420864
      i32.add
      i32.load8_u
      i32.add
      local.set $3
      local.get $2
      i32.const 1
      i32.add
      local.set $2
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|1
     end
    end
    local.get $1
    i32.const 2
    i32.shl
    i32.const 21421888
    i32.add
    local.tee $0
    f32.load
    local.set $4
    local.get $0
    local.get $2
    i32.const 0
    i32.gt_s
    if (result f32)
     local.get $3
     f32.convert_i32_u
     local.get $2
     f32.convert_i32_s
     f32.const 255
     f32.mul
     f32.div
    else
     f32.const 0
    end
    local.tee $8
    local.get $4
    f32.gt
    if (result f32)
     local.get $4
     local.get $8
     local.get $4
     f32.sub
     f32.const 0.550000011920929
     f32.mul
     f32.add
    else
     local.get $4
     f32.const 0.8399999737739563
     f32.mul
     local.get $8
     f32.const 0.1599999964237213
     f32.mul
     f32.add
    end
    f32.store
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $for-loop|0
   end
  end
 )
 (func $assembly/fmp4_mux/writeVideoTrak (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  i32.const 22470860
  i32.const 0
  i32.store
  i32.const 22470864
  i32.const 116
  i32.store8
  i32.const 22470865
  i32.const 114
  i32.store8
  i32.const 22470866
  i32.const 97
  i32.store8
  i32.const 22470867
  i32.const 107
  i32.store8
  i32.const 22470868
  i32.const 0
  i32.store
  i32.const 22470872
  i32.const 116
  i32.store8
  i32.const 22470873
  i32.const 107
  i32.store8
  i32.const 22470874
  i32.const 104
  i32.store8
  i32.const 22470875
  i32.const 100
  i32.store8
  i32.const 22470876
  i32.const 117440512
  i32.store
  i32.const 22470880
  i32.const 0
  i32.store
  i32.const 22470884
  i32.const 0
  i32.store
  i32.const 22470888
  i32.const 16777216
  i32.store
  i32.const 22470892
  i32.const 0
  i32.store
  i32.const 22470896
  i32.const 0
  i32.store
  i32.const 22470900
  i64.const 0
  i64.store align=1
  i32.const 22470908
  i32.const 0
  i32.store16
  i32.const 22470910
  i32.const 0
  i32.store16
  i32.const 22470912
  i32.const 0
  i32.store16
  i32.const 22470914
  i32.const 0
  i32.store16
  i32.const 22470916
  i32.const 256
  i32.store
  i32.const 22470920
  i32.const 0
  i32.store
  i32.const 22470924
  i32.const 0
  i32.store
  i32.const 22470928
  i32.const 0
  i32.store
  i32.const 22470932
  i32.const 256
  i32.store
  i32.const 22470936
  i32.const 0
  i32.store
  i32.const 22470940
  i32.const 0
  i32.store
  i32.const 22470944
  i32.const 0
  i32.store
  i32.const 22470948
  i32.const 64
  i32.store
  i32.const 22470952
  global.get $assembly/bitstream/SpsMetadata.width
  i32.const 16
  i32.shl
  local.tee $0
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $0
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  i32.const 22470956
  global.get $assembly/bitstream/SpsMetadata.height
  i32.const 16
  i32.shl
  local.tee $0
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $0
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  i32.const 22470868
  i32.const 1543503872
  i32.store
  i32.const 22470960
  i32.const 0
  i32.store
  i32.const 22470964
  i32.const 109
  i32.store8
  i32.const 22470965
  i32.const 100
  i32.store8
  i32.const 22470966
  i32.const 105
  i32.store8
  i32.const 22470967
  i32.const 97
  i32.store8
  i32.const 22470968
  i32.const 0
  i32.store
  i32.const 22470972
  i32.const 109
  i32.store8
  i32.const 22470973
  i32.const 100
  i32.store8
  i32.const 22470974
  i32.const 104
  i32.store8
  i32.const 22470975
  i32.const 100
  i32.store8
  i32.const 22470976
  i32.const 0
  i32.store
  i32.const 22470980
  i32.const 0
  i32.store
  i32.const 22470984
  i32.const 0
  i32.store
  i32.const 22470988
  i32.const -1872822016
  i32.store
  i32.const 22470992
  i32.const 0
  i32.store
  i32.const 22470996
  i32.const 50261
  i32.store16
  i32.const 22470998
  i32.const 0
  i32.store16
  i32.const 22470968
  i32.const 536870912
  i32.store
  i32.const 22471000
  i32.const 0
  i32.store
  i32.const 22471004
  i32.const 104
  i32.store8
  i32.const 22471005
  i32.const 100
  i32.store8
  i32.const 22471006
  i32.const 108
  i32.store8
  i32.const 22471007
  i32.const 114
  i32.store8
  i32.const 22471008
  i32.const 0
  i32.store
  i32.const 22471012
  i32.const 0
  i32.store
  i32.const 22471016
  i32.const 118
  i32.store8
  i32.const 22471017
  i32.const 105
  i32.store8
  i32.const 22471018
  i32.const 100
  i32.store8
  i32.const 22471019
  i32.const 101
  i32.store8
  i32.const 22471020
  i32.const 0
  i32.const 12
  memory.fill
  i32.const 22471032
  i32.const 0
  i32.store8
  i32.const 22471000
  i32.const 553648128
  i32.store
  i32.const 22471033
  i32.const 0
  i32.store
  i32.const 22471037
  i32.const 109
  i32.store8
  i32.const 22471038
  i32.const 105
  i32.store8
  i32.const 22471039
  i32.const 110
  i32.store8
  i32.const 22471040
  i32.const 102
  i32.store8
  i32.const 22471041
  i32.const 0
  i32.store
  i32.const 22471045
  i32.const 118
  i32.store8
  i32.const 22471046
  i32.const 109
  i32.store8
  i32.const 22471047
  i32.const 104
  i32.store8
  i32.const 22471048
  i32.const 100
  i32.store8
  i32.const 22471049
  i32.const 16777216
  i32.store
  i32.const 22471053
  i64.const 0
  i64.store align=1
  i32.const 22471041
  i32.const 335544320
  i32.store
  i32.const 22471061
  i32.const 0
  i32.store
  i32.const 22471065
  i32.const 100
  i32.store8
  i32.const 22471066
  i32.const 105
  i32.store8
  i32.const 22471067
  i32.const 110
  i32.store8
  i32.const 22471068
  i32.const 102
  i32.store8
  i32.const 22471069
  i32.const 0
  i32.store
  i32.const 22471073
  i32.const 100
  i32.store8
  i32.const 22471074
  i32.const 114
  i32.store8
  i32.const 22471075
  i32.const 101
  i32.store8
  i32.const 22471076
  i32.const 102
  i32.store8
  i32.const 22471077
  i32.const 0
  i32.store
  i32.const 22471081
  i32.const 16777216
  i32.store
  i32.const 22471085
  i32.const 0
  i32.store
  i32.const 22471089
  i32.const 117
  i32.store8
  i32.const 22471090
  i32.const 114
  i32.store8
  i32.const 22471091
  i32.const 108
  i32.store8
  i32.const 22471092
  i32.const 32
  i32.store8
  i32.const 22471093
  i32.const 16777216
  i32.store
  i32.const 22471085
  i32.const 201326592
  i32.store
  i32.const 22471069
  i32.const 469762048
  i32.store
  i32.const 22471061
  i32.const 603979776
  i32.store
  i32.const 22471097
  i32.const 0
  i32.store
  i32.const 22471101
  i32.const 115
  i32.store8
  i32.const 22471102
  i32.const 116
  i32.store8
  i32.const 22471103
  i32.const 98
  i32.store8
  i32.const 22471104
  i32.const 108
  i32.store8
  i32.const 22471105
  i32.const 0
  i32.store
  i32.const 22471109
  i32.const 115
  i32.store8
  i32.const 22471110
  i32.const 116
  i32.store8
  i32.const 22471111
  i32.const 115
  i32.store8
  i32.const 22471112
  i32.const 100
  i32.store8
  i32.const 22471113
  i32.const 0
  i32.store
  i32.const 22471117
  i32.const 16777216
  i32.store
  i32.const 22471121
  i32.const 0
  i32.store
  i32.const 22471125
  i32.const 97
  i32.store8
  i32.const 22471126
  i32.const 118
  i32.store8
  i32.const 22471127
  i32.const 99
  i32.store8
  i32.const 22471128
  i32.const 49
  i32.store8
  i32.const 22471129
  i32.const 0
  i32.const 6
  memory.fill
  i32.const 22471135
  i32.const 256
  i32.store16
  i32.const 22471137
  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
  v128.store align=1
  i32.const 22471153
  global.get $assembly/bitstream/SpsMetadata.width
  i32.const 65535
  i32.and
  local.tee $0
  i32.const 8
  i32.shl
  local.get $0
  i32.const 8
  i32.shr_u
  i32.or
  i32.store16
  i32.const 22471155
  global.get $assembly/bitstream/SpsMetadata.height
  i32.const 65535
  i32.and
  local.tee $0
  i32.const 8
  i32.shl
  local.get $0
  i32.const 8
  i32.shr_u
  i32.or
  i32.store16
  i32.const 22471157
  i32.const 18432
  i32.store
  i32.const 22471161
  i32.const 18432
  i32.store
  i32.const 22471165
  i32.const 0
  i32.store
  i32.const 22471169
  i32.const 256
  i32.store16
  i32.const 22471171
  i32.const 0
  i32.const 32
  memory.fill
  i32.const 22471203
  i32.const 6144
  i32.store16
  i32.const 22471205
  i32.const 65535
  i32.store16
  i32.const 22471207
  i32.const 0
  i32.store
  i32.const 22471211
  i32.const 97
  i32.store8
  i32.const 22471212
  i32.const 118
  i32.store8
  i32.const 22471213
  i32.const 99
  i32.store8
  i32.const 22471214
  i32.const 67
  i32.store8
  i32.const 22471215
  i32.const 1
  i32.store8
  i32.const 22471216
  global.get $assembly/bitstream/SpsMetadata.profile
  i32.store8
  i32.const 22471217
  global.get $assembly/bitstream/SpsMetadata.compat
  i32.store8
  i32.const 22471218
  global.get $assembly/bitstream/SpsMetadata.level
  i32.store8
  i32.const 22471219
  i32.const 255
  i32.store8
  global.get $assembly/ts_demux/DemuxState.spsLen
  i32.const 0
  i32.gt_s
  if (result i32)
   i32.const 22471220
   i32.const 225
   i32.store8
   i32.const 22471221
   global.get $assembly/ts_demux/DemuxState.spsLen
   i32.const 65535
   i32.and
   local.tee $0
   i32.const 8
   i32.shl
   local.get $0
   i32.const 8
   i32.shr_u
   i32.or
   i32.store16
   global.get $assembly/ts_demux/DemuxState.spsLen
   local.tee $0
   i32.const 0
   i32.le_s
   if (result i32)
    i32.const 503
   else
    i32.const 22471223
    i32.const 21270528
    local.get $0
    memory.copy
    local.get $0
    i32.const 503
    i32.add
   end
  else
   i32.const 22471220
   i32.const 224
   i32.store8
   i32.const 501
  end
  local.set $0
  i32.const 22471207
  global.get $assembly/ts_demux/DemuxState.ppsLen
  i32.const 0
  i32.gt_s
  if (result i32)
   local.get $0
   i32.const 22470720
   i32.add
   i32.const 1
   i32.store8
   local.get $0
   i32.const 1
   i32.add
   local.tee $0
   i32.const 22470720
   i32.add
   global.get $assembly/ts_demux/DemuxState.ppsLen
   i32.const 65535
   i32.and
   local.tee $1
   i32.const 8
   i32.shl
   local.get $1
   i32.const 8
   i32.shr_u
   i32.or
   i32.store16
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
    i32.const 22470720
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
   i32.const 22470720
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
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $1
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  i32.const 22471121
  local.get $0
  i32.const 401
  i32.sub
  local.tee $1
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $1
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  i32.const 22471105
  local.get $0
  i32.const 385
  i32.sub
  local.tee $1
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $1
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $0
  i32.const 22470720
  i32.add
  local.tee $1
  i32.const 0
  i32.store
  local.get $0
  i32.const 4
  i32.add
  local.tee $2
  i32.const 22470720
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
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $1
  local.get $2
  i32.const 4
  i32.add
  local.tee $1
  local.get $0
  i32.sub
  local.tee $0
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $0
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $1
  i32.const 22470720
  i32.add
  local.tee $0
  i32.const 0
  i32.store
  local.get $1
  i32.const 4
  i32.add
  local.tee $2
  i32.const 22470720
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
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $0
  local.get $2
  i32.const 4
  i32.add
  local.tee $0
  local.get $1
  i32.sub
  local.tee $1
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $1
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $0
  i32.const 22470720
  i32.add
  local.tee $1
  i32.const 0
  i32.store
  local.get $0
  i32.const 4
  i32.add
  local.tee $2
  i32.const 22470720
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
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $1
  local.get $2
  i32.const 4
  i32.add
  local.tee $1
  local.get $0
  i32.sub
  local.tee $0
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $0
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $1
  i32.const 22470720
  i32.add
  local.tee $0
  i32.const 0
  i32.store
  local.get $1
  i32.const 4
  i32.add
  local.tee $2
  i32.const 22470720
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
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $2
  i32.const 4
  i32.add
  local.tee $2
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $0
  local.get $2
  i32.const 4
  i32.add
  local.tee $0
  local.get $1
  i32.sub
  local.tee $1
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $1
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  i32.const 22471097
  local.get $0
  i32.const 377
  i32.sub
  local.tee $1
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $1
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  i32.const 22471033
  local.get $0
  i32.const 313
  i32.sub
  local.tee $1
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $1
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  i32.const 22470960
  local.get $0
  i32.const 240
  i32.sub
  local.tee $1
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $1
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  i32.const 22470860
  local.get $0
  i32.const 140
  i32.sub
  local.tee $1
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $1
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $0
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
  local.get $0
  i32.const 22470720
  i32.add
  local.tee $1
  i32.const 0
  i32.store
  local.get $0
  i32.const 4
  i32.add
  local.tee $2
  i32.const 22470720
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
  i32.const 22470720
  i32.add
  local.tee $3
  i32.const 0
  i32.store
  local.get $2
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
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
  i32.const 22470720
  i32.add
  i32.const 117440512
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 33554432
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i64.const 0
  i64.store align=1
  local.get $4
  i32.const 8
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store16
  local.get $4
  i32.const 2
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store16
  local.get $4
  i32.const 2
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 1
  i32.store16
  local.get $4
  i32.const 2
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store16
  local.get $4
  i32.const 2
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 256
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 256
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 64
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $3
  local.get $4
  i32.const 4
  i32.add
  local.tee $3
  local.get $2
  i32.sub
  local.tee $2
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $2
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $3
  i32.const 22470720
  i32.add
  local.tee $2
  i32.const 0
  i32.store
  local.get $3
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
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
  local.get $4
  i32.const 4
  i32.add
  local.tee $4
  i32.const 22470720
  i32.add
  local.tee $5
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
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
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
  i32.add
  global.get $assembly/ts_demux/DemuxState.audioSampleRate
  local.tee $7
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $7
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
  i32.add
  i32.const 50261
  i32.store16
  local.get $6
  i32.const 2
  i32.add
  local.tee $6
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store16
  local.get $5
  local.get $6
  i32.const 2
  i32.add
  local.tee $5
  local.get $4
  i32.sub
  local.tee $4
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $4
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $5
  i32.const 22470720
  i32.add
  local.tee $4
  i32.const 0
  i32.store
  local.get $5
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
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
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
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
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
  i32.add
  i32.const 0
  i32.const 12
  memory.fill
  local.get $6
  i32.const 12
  i32.add
  local.tee $6
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store8
  local.get $4
  local.get $6
  i32.const 1
  i32.add
  local.tee $4
  local.get $5
  i32.sub
  local.tee $5
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $5
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $4
  i32.const 22470720
  i32.add
  local.tee $5
  i32.const 0
  i32.store
  local.get $4
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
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
  local.get $6
  i32.const 4
  i32.add
  local.tee $6
  i32.const 22470720
  i32.add
  local.tee $7
  i32.const 0
  i32.store
  local.get $6
  i32.const 4
  i32.add
  local.tee $8
  i32.const 22470720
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
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $7
  local.get $8
  i32.const 4
  i32.add
  local.tee $7
  local.get $6
  i32.sub
  local.tee $6
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $6
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $7
  i32.const 22470720
  i32.add
  local.tee $6
  i32.const 0
  i32.store
  local.get $7
  i32.const 4
  i32.add
  local.tee $8
  i32.const 22470720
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
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  i32.const 22470720
  i32.add
  local.tee $9
  i32.const 0
  i32.store
  local.get $8
  i32.const 4
  i32.add
  local.tee $10
  i32.const 22470720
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
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $10
  i32.const 4
  i32.add
  local.tee $10
  i32.const 22470720
  i32.add
  i32.const 16777216
  i32.store
  local.get $10
  i32.const 4
  i32.add
  local.tee $10
  i32.const 22470720
  i32.add
  local.tee $11
  i32.const 0
  i32.store
  local.get $10
  i32.const 4
  i32.add
  local.tee $12
  i32.const 22470720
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
  i32.const 22470720
  i32.add
  i32.const 16777216
  i32.store
  local.get $11
  local.get $12
  i32.const 4
  i32.add
  local.tee $11
  local.get $10
  i32.sub
  local.tee $10
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $10
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $9
  local.get $11
  local.get $8
  i32.sub
  local.tee $8
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $8
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $6
  local.get $11
  local.get $7
  i32.sub
  local.tee $6
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $6
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $11
  i32.const 22470720
  i32.add
  local.tee $6
  i32.const 0
  i32.store
  local.get $11
  i32.const 4
  i32.add
  local.tee $7
  i32.const 22470720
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
  local.get $7
  i32.const 4
  i32.add
  local.tee $7
  i32.const 22470720
  i32.add
  local.tee $8
  i32.const 0
  i32.store
  local.get $7
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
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
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
  i32.add
  i32.const 16777216
  i32.store
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
  i32.add
  local.tee $10
  i32.const 0
  i32.store
  local.get $9
  i32.const 4
  i32.add
  local.tee $12
  i32.const 22470720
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
  local.get $12
  i32.const 4
  i32.add
  local.tee $12
  i32.const 22470720
  i32.add
  i32.const 0
  i32.const 6
  memory.fill
  local.get $12
  i32.const 6
  i32.add
  local.tee $12
  i32.const 22470720
  i32.add
  i32.const 256
  i32.store16
  local.get $12
  i32.const 2
  i32.add
  local.tee $12
  i32.const 22470720
  i32.add
  i64.const 0
  i64.store align=1
  local.get $12
  i32.const 8
  i32.add
  local.tee $12
  i32.const 22470720
  i32.add
  global.get $assembly/ts_demux/DemuxState.audioChannels
  i32.const 65535
  i32.and
  local.tee $13
  i32.const 8
  i32.shl
  local.get $13
  i32.const 8
  i32.shr_u
  i32.or
  i32.store16
  local.get $12
  i32.const 2
  i32.add
  local.tee $12
  i32.const 22470720
  i32.add
  i32.const 4096
  i32.store16
  local.get $12
  i32.const 2
  i32.add
  local.tee $12
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store align=1
  local.get $12
  i32.const 4
  i32.add
  local.tee $12
  i32.const 22470720
  i32.add
  i32.const 65535
  global.get $assembly/ts_demux/DemuxState.audioSampleRate
  local.tee $13
  local.get $13
  i32.const 65535
  i32.ge_s
  select
  i32.const 16
  i32.shl
  local.tee $13
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $13
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $12
  i32.const 4
  i32.add
  local.tee $12
  i32.const 22470720
  i32.add
  local.tee $13
  i32.const 0
  i32.store
  local.get $12
  i32.const 4
  i32.add
  local.tee $14
  i32.const 22470720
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
  local.get $14
  i32.const 4
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $14
  i32.const 4
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 3
  i32.store8
  local.get $14
  i32.const 1
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 25
  i32.store8
  local.get $14
  i32.const 1
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 512
  i32.store16
  local.get $14
  i32.const 2
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store8
  local.get $14
  i32.const 1
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 4
  i32.store8
  local.get $14
  i32.const 1
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 17
  i32.store8
  local.get $14
  i32.const 1
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 64
  i32.store8
  local.get $14
  i32.const 1
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 21
  i32.store8
  local.get $14
  i32.const 1
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  local.tee $15
  i32.const 0
  i32.store16
  local.get $15
  i32.const 0
  i32.store8 offset=2
  local.get $14
  i32.const 3
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 15991040
  i32.store
  local.get $14
  i32.const 4
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 15991040
  i32.store
  local.get $14
  i32.const 4
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 5
  i32.store8
  local.get $14
  i32.const 1
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 2
  i32.store8
  local.get $14
  i32.const 1
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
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
  local.tee $15
  i32.const 8
  i32.shl
  local.get $15
  i32.const 8
  i32.shr_u
  i32.or
  i32.store16
  local.get $14
  i32.const 2
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 6
  i32.store8
  local.get $14
  i32.const 1
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 1
  i32.store8
  local.get $14
  i32.const 1
  i32.add
  local.tee $14
  i32.const 22470720
  i32.add
  i32.const 2
  i32.store8
  local.get $13
  local.get $14
  i32.const 1
  i32.add
  local.tee $13
  local.get $12
  i32.sub
  local.tee $12
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $12
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $10
  local.get $13
  local.get $9
  i32.sub
  local.tee $9
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $9
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $8
  local.get $13
  local.get $7
  i32.sub
  local.tee $7
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $7
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $13
  i32.const 22470720
  i32.add
  local.tee $7
  i32.const 0
  i32.store
  local.get $13
  i32.const 4
  i32.add
  local.tee $8
  i32.const 22470720
  i32.add
  local.tee $9
  i32.const 115
  i32.store8
  local.get $9
  i32.const 116
  i32.store8 offset=1
  local.get $9
  i32.const 116
  i32.store8 offset=2
  local.get $9
  i32.const 115
  i32.store8 offset=3
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $8
  i32.const 4
  i32.add
  local.tee $8
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $7
  local.get $8
  i32.const 4
  i32.add
  local.tee $7
  local.get $13
  i32.sub
  local.tee $8
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $8
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $7
  i32.const 22470720
  i32.add
  local.tee $8
  i32.const 0
  i32.store
  local.get $7
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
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
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $8
  local.get $9
  i32.const 4
  i32.add
  local.tee $8
  local.get $7
  i32.sub
  local.tee $7
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $7
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $8
  i32.const 22470720
  i32.add
  local.tee $7
  i32.const 0
  i32.store
  local.get $8
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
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
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $7
  local.get $9
  i32.const 4
  i32.add
  local.tee $7
  local.get $8
  i32.sub
  local.tee $8
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $8
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $7
  i32.const 22470720
  i32.add
  local.tee $8
  i32.const 0
  i32.store
  local.get $7
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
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
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $9
  i32.const 4
  i32.add
  local.tee $9
  i32.const 22470720
  i32.add
  i32.const 0
  i32.store
  local.get $8
  local.get $9
  i32.const 4
  i32.add
  local.tee $8
  local.get $7
  i32.sub
  local.tee $7
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $7
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $6
  local.get $8
  local.get $11
  i32.sub
  local.tee $6
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $6
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $5
  local.get $8
  local.get $4
  i32.sub
  local.tee $4
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $4
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $2
  local.get $8
  local.get $3
  i32.sub
  local.tee $2
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $2
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
  local.get $1
  local.get $8
  local.get $0
  i32.sub
  local.tee $0
  i32.const -16711936
  i32.and
  i32.const 8
  i32.rotl
  local.get $0
  i32.const 16711935
  i32.and
  i32.const 8
  i32.rotr
  i32.or
  i32.store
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
