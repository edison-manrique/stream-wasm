export type ChannelMediaType = 'tv' | 'radio';

export interface Channel {
  id: string;
  number: string;
  name: string;
  url: string;
  logo?: string;
  group: string;
  tvgId?: string;
  tvgName?: string;
  language?: string;
  mediaType: ChannelMediaType;
  isLive?: boolean;
}

export interface PlaylistMeta {
  id: string;
  name: string;
  sourceUrl?: string;
  epgUrl?: string;
  channelCount: number;
  updatedAt: number;
  isDefault?: boolean;
}

export interface EpgProgramme {
  id: string;
  channelId: string;
  title: string;
  subTitle?: string;
  description?: string;
  category?: string;
  startMs: number;
  stopMs: number;
}

export interface ChannelNowNext {
  current: EpgProgramme | null;
  next: EpgProgramme | null;
  upcoming: EpgProgramme[];
  progressPercent: number;
  remainingMinutes: number;
}

export interface HlsQualityLevel {
  index: number;
  bandwidth: number;
  width?: number;
  height?: number;
  codecs?: string;
  audioGroup?: string;
  audioUrl?: string;
  label: string;
  url: string;
}

export type PlaybackStatus =
  | 'idle'
  | 'loading'
  | 'playing'
  | 'paused'
  | 'buffering'
  | 'error';

export interface PlayerTelemetry {
  engineMode: 'wasm-mse' | 'wasm-aac' | 'fmp4-mse' | 'native' | 'direct' | 'radio-audio';
  videoCodec: string;
  resolution: string;
  bitrateKbps: number;
  bufferSeconds: number;
  wasmPackets: number;
  wasmKeyframes: number;
  isAudioOnly?: boolean;
}

export type AppView = 'player' | 'epg' | 'playlists';
