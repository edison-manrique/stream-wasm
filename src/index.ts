export { HlsWasmEngine, WasmErrorFlag, decodeWasmErrorFlags } from './lib/hlsWasm';
export type { WasmRemuxResult, WasmRemuxStats } from './lib/hlsWasm';

export { IntegratedHlsPlayer, toProxiedUrl } from './lib/hlsPlayer';
export type { HlsPlayerCallbacks } from './lib/hlsPlayer';
export {
  computeBufferedAhead,
  createLiveTrackCursor,
  findGapJumpTarget,
  seedInitialLiveWindow,
  selectNewLiveSegments,
} from './lib/hlsTimeline';
export type {
  BufferedTimeRange,
  LiveTrackCursorState,
  TimelineSegmentRef,
} from './lib/hlsTimeline';

export { parseM3uPlaylist, parseHlsManifest, resolveUrl } from './lib/m3uParser';
export type {
  ParsedM3uPlaylist,
  ParsedHlsManifest,
  HlsSegment,
  HlsByteRange,
  HlsKeyInfo,
} from './lib/m3uParser';

export {
  inspectMp4Init,
  inspectMp4FragmentBaseTimeSec,
  resolveCmafCodecString,
  formatStreamCodecLabel,
  looksLikeMpegTs,
  selectSupportedSourceBufferCodec,
} from './lib/mp4Inspect';
export type { Mp4InitInfo } from './lib/mp4Inspect';

export {
  parseXmltv,
  parseXmltvTimestamp,
  generateLiveEpgForChannels,
  getChannelNowNext,
  formatTimeHHMM,
  formatDurationMin,
} from './lib/epgParser';

export {
  addHiddenChannel,
  normalizeFavoriteChannel,
  toggleFavoriteChannel,
  reorderFavoriteChannels,
  mergeFavoriteChannels,
  removeHiddenChannelByUrl,
  serializeFavoritesM3u,
  parseFavoritesImport,
} from './lib/favorites';

export type {
  Channel,
  ChannelMediaType,
  ChannelNowNext,
  EpgProgramme,
  HlsQualityLevel,
  PlaybackStatus,
  PlayerTelemetry,
  PlaylistMeta,
  AppView,
} from './types/iptv';
