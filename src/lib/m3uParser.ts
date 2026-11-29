import type { Channel, ChannelMediaType, HlsQualityLevel } from '../types/iptv';

export interface ParsedM3uPlaylist {
  epgUrl?: string;
  channels: Channel[];
}

export interface HlsByteRange {
  length: number;
  offset?: number;
}

export interface HlsKeyInfo {
  method: string;
  uri?: string;
  iv?: string;
}

export interface HlsSegment {
  uri: string;
  duration: number;
  sequence: number;
  discontinuity: boolean;
  mapUri?: string;
  mapByteRange?: HlsByteRange;
  byteRange?: HlsByteRange;
  key?: HlsKeyInfo;
}

export interface ParsedHlsManifest {
  isMaster: boolean;
  levels: HlsQualityLevel[];
  segments: HlsSegment[];
  targetDuration: number;
  mediaSequence: number;
  isEndList: boolean;
  mapUri?: string;
}

export function resolveUrl(baseUrl: string, relativeOrAbsolute: string): string {
  const trimmed = relativeOrAbsolute.trim();
  if (/^https?:\/\//i.test(trimmed) || trimmed.startsWith('blob:') || trimmed.startsWith('data:')) {
    return trimmed;
  }
  try {
    return new URL(trimmed, baseUrl).toString();
  } catch {
    return trimmed;
  }
}

function parseAttributes(raw: string): Record<string, string> {
  const attrs: Record<string, string> = {};
  const attrRegex = /([A-Za-z0-9_-]+)=(?:"([^"]*)"|([^\s,]*))/g;
  let match: RegExpExecArray | null;
  while ((match = attrRegex.exec(raw)) !== null) {
    const key = match[1].toLowerCase();
    const value = (match[2] ?? match[3] ?? '').trim();
    attrs[key] = value;
  }
  return attrs;
}

const AUDIO_EXT_REGEX = /\.(mp3|aac|aacp|ogg|oga|opus|flac|m4a|wav)(\?.*)?$/i;

export function inferChannelMediaType(
  url: string,
  attrs: Record<string, string>,
  group: string,
  name: string,
): ChannelMediaType {
  if (attrs['radio']?.toLowerCase() === 'true') return 'radio';
  if (AUDIO_EXT_REGEX.test(url)) return 'radio';
  const lowerUrl = url.toLowerCase();
  if (
    lowerUrl.includes(';stream.mp3') ||
    lowerUrl.includes('/stream.mp3') ||
    lowerUrl.includes('icecast') ||
    lowerUrl.includes('shoutcast') ||
    lowerUrl.includes('somafm.com') ||
    lowerUrl.includes('streamguys') ||
    lowerUrl.includes('radiostream')
  ) {
    return 'radio';
  }
  const grpLower = group.toLowerCase();
  if (
    (grpLower.includes('radio') || grpLower === 'audio') &&
    !lowerUrl.includes('.m3u8')
  ) {
    return 'radio';
  }
  if (name.toLowerCase().includes('[radio]')) return 'radio';
  return 'tv';
}

export function parseM3uPlaylist(content: string): ParsedM3uPlaylist {
  const lines = content.replace(/\r\n/g, '\n').replace(/\r/g, '\n').split('\n');
  let epgUrl: string | undefined;
  const channels: Channel[] = [];

  let pendingInfo: {
    name: string;
    tvgId?: string;
    tvgName?: string;
    logo?: string;
    group?: string;
    number?: string;
    language?: string;
    attrs: Record<string, string>;
  } | null = null;
  let pendingGroup: string | undefined;

  for (let i = 0; i < lines.length; i++) {
    const line = lines[i].trim();
    if (!line) continue;

    if (line.startsWith('#EXTM3U')) {
      const attrs = parseAttributes(line);
      epgUrl = attrs['url-tvg'] || attrs['x-tvg-url'] || attrs['tvg-url'] || undefined;
      continue;
    }

    if (line.startsWith('#EXTGRP:')) {
      pendingGroup = line.slice(8).trim();
      if (pendingInfo && (!pendingInfo.group || pendingInfo.group === 'General')) {
        pendingInfo.group = pendingGroup;
      }
      continue;
    }

    // iptv-org streams frequently include #EXTVLCOPT or #KODIPROP between #EXTINF and URL
    if (line.startsWith('#EXTVLCOPT:') || line.startsWith('#KODIPROP:')) {
      continue;
    }

    if (line.startsWith('#EXTINF:')) {
      const afterPrefix = line.slice(8);
      let inQuotes = false;
      let commaIdx = -1;
      for (let j = 0; j < afterPrefix.length; j++) {
        const ch = afterPrefix[j];
        if (ch === '"') inQuotes = !inQuotes;
        else if (ch === ',' && !inQuotes) {
          commaIdx = j;
          break;
        }
      }
      const metaPart = commaIdx >= 0 ? afterPrefix.slice(0, commaIdx) : afterPrefix;
      const titlePart = commaIdx >= 0 ? afterPrefix.slice(commaIdx + 1).trim() : '';
      const attrs = parseAttributes(metaPart);

      const rawGroup = attrs['group-title'] || pendingGroup || '';
      const cleanGroup = rawGroup.split(';')[0].trim() || (attrs['radio'] === 'true' ? 'Radio' : 'General');

      pendingInfo = {
        name: titlePart || attrs['tvg-name'] || `Canal ${channels.length + 1}`,
        tvgId: attrs['tvg-id'] || undefined,
        tvgName: attrs['tvg-name'] || undefined,
        logo: attrs['tvg-logo'] || undefined,
        group: cleanGroup,
        number: attrs['tvg-chno'] || undefined,
        language: attrs['tvg-language'] || undefined,
        attrs,
      };
      continue;
    }

    if (line.startsWith('#')) {
      continue;
    }

    if (/^(https?:\/\/|\/)/i.test(line)) {
      const idx = channels.length + 1;
      const info = pendingInfo ?? {
        name: `Canal ${idx}`,
        group: pendingGroup || 'General',
        attrs: {},
      };
      const paddedNum = info.number || String(idx).padStart(3, '0');
      const stableId = info.tvgId
        ? `${info.tvgId}__${idx}`
        : `ch_${idx}_${info.name.toLowerCase().replace(/[^a-z0-9]+/g, '_')}`;
      const group = info.group || 'General';
      const mediaType = inferChannelMediaType(line, info.attrs, group, info.name);

      channels.push({
        id: stableId,
        number: paddedNum,
        name: info.name,
        url: line,
        logo: info.logo,
        group,
        tvgId: info.tvgId,
        tvgName: info.tvgName,
        language: info.language,
        mediaType,
        isLive: true,
      });

      pendingInfo = null;
      pendingGroup = undefined;
    }
  }

  return { epgUrl, channels };
}

function parseByteRangeValue(raw: string): HlsByteRange | undefined {
  const trimmed = raw.trim();
  if (!trimmed) return undefined;
  const [lenStr, offStr] = trimmed.split('@');
  const length = parseInt(lenStr, 10);
  if (!Number.isFinite(length) || length <= 0) return undefined;
  const offset = offStr !== undefined ? parseInt(offStr, 10) : undefined;
  return {
    length,
    offset: offset !== undefined && Number.isFinite(offset) && offset >= 0 ? offset : undefined,
  };
}

export function parseHlsManifest(content: string, manifestUrl: string): ParsedHlsManifest {
  const lines = content.replace(/\r\n/g, '\n').replace(/\r/g, '\n').split('\n');
  const levels: HlsQualityLevel[] = [];
  const segments: HlsSegment[] = [];
  const audioGroups = new Map<string, string>();

  let isMaster = false;
  let targetDuration = 6;
  let mediaSequence = 0;
  let isEndList = false;
  let currentMapUri: string | undefined;
  let currentMapByteRange: HlsByteRange | undefined;
  let currentKey: HlsKeyInfo | undefined;

  let pendingStreamInf: {
    bandwidth: number;
    width?: number;
    height?: number;
    codecs?: string;
    audioGroup?: string;
  } | null = null;

  let pendingDuration = 0;
  let pendingDiscontinuity = false;
  let pendingByteRange: HlsByteRange | undefined;
  let lastByteRangeEnd = 0;
  let hasExtInf = false;

  for (let i = 0; i < lines.length; i++) {
    const line = lines[i].trim();
    if (!line) continue;

    if (line.startsWith('#EXT-X-MEDIA:')) {
      const attrs = parseAttributes(line.slice(13));
      if (
        attrs['type']?.toUpperCase() === 'AUDIO' &&
        attrs['group-id'] &&
        attrs['uri']
      ) {
        const groupId = attrs['group-id'];
        const resolved = resolveUrl(manifestUrl, attrs['uri']);
        if (!audioGroups.has(groupId) || attrs['default']?.toUpperCase() === 'YES') {
          audioGroups.set(groupId, resolved);
        }
      }
      continue;
    }

    if (line.startsWith('#EXT-X-STREAM-INF:')) {
      isMaster = true;
      const attrs = parseAttributes(line.slice(18));
      const bw = parseInt(attrs['bandwidth'] || attrs['average-bandwidth'] || '0', 10) || 0;
      let width: number | undefined;
      let height: number | undefined;
      if (attrs['resolution']) {
        const parts = attrs['resolution'].split('x');
        if (parts.length === 2) {
          width = parseInt(parts[0], 10) || undefined;
          height = parseInt(parts[1], 10) || undefined;
        }
      }
      pendingStreamInf = {
        bandwidth: bw,
        width,
        height,
        codecs: attrs['codecs'],
        audioGroup: attrs['audio'],
      };
      continue;
    }

    if (line.startsWith('#EXT-X-TARGETDURATION:')) {
      targetDuration = parseFloat(line.slice(22)) || 6;
      continue;
    }

    if (line.startsWith('#EXT-X-MEDIA-SEQUENCE:')) {
      mediaSequence = parseInt(line.slice(22), 10) || 0;
      continue;
    }

    if (line.startsWith('#EXT-X-KEY:')) {
      const attrs = parseAttributes(line.slice(11));
      const method = (attrs['method'] || 'NONE').toUpperCase();
      if (method === 'NONE') {
        currentKey = undefined;
      } else {
        currentKey = {
          method,
          uri: attrs['uri'] ? resolveUrl(manifestUrl, attrs['uri']) : undefined,
          iv: attrs['iv'],
        };
      }
      continue;
    }

    if (line.startsWith('#EXT-X-MAP:')) {
      const attrs = parseAttributes(line.slice(11));
      if (attrs['uri']) {
        currentMapUri = resolveUrl(manifestUrl, attrs['uri']);
        currentMapByteRange = attrs['byterange']
          ? parseByteRangeValue(attrs['byterange'])
          : undefined;
      }
      continue;
    }

    if (line.startsWith('#EXT-X-BYTERANGE:')) {
      const parsedRange = parseByteRangeValue(line.slice(17));
      if (parsedRange) {
        const offset = parsedRange.offset ?? lastByteRangeEnd;
        pendingByteRange = { length: parsedRange.length, offset };
        lastByteRangeEnd = offset + parsedRange.length;
      }
      continue;
    }

    if (line === '#EXT-X-DISCONTINUITY') {
      pendingDiscontinuity = true;
      continue;
    }

    if (line === '#EXT-X-ENDLIST') {
      isEndList = true;
      continue;
    }

    if (line.startsWith('#EXTINF:')) {
      const durStr = line.slice(8).split(',')[0].trim();
      pendingDuration = parseFloat(durStr) || targetDuration;
      hasExtInf = true;
      continue;
    }

    if (line.startsWith('#')) continue;

    if (pendingStreamInf) {
      const url = resolveUrl(manifestUrl, line);
      const mbps = (pendingStreamInf.bandwidth / 1_000_000).toFixed(1);
      const label = pendingStreamInf.height
        ? `${pendingStreamInf.height}p · ${mbps} Mbps`
        : `${mbps} Mbps`;

      levels.push({
        index: levels.length,
        bandwidth: pendingStreamInf.bandwidth,
        width: pendingStreamInf.width,
        height: pendingStreamInf.height,
        codecs: pendingStreamInf.codecs,
        audioGroup: pendingStreamInf.audioGroup,
        audioUrl: pendingStreamInf.audioGroup ? audioGroups.get(pendingStreamInf.audioGroup) : undefined,
        label,
        url,
      });
      pendingStreamInf = null;
      continue;
    }

    if (hasExtInf) {
      segments.push({
        uri: resolveUrl(manifestUrl, line),
        duration: pendingDuration,
        sequence: mediaSequence + segments.length,
        discontinuity: pendingDiscontinuity,
        mapUri: currentMapUri,
        mapByteRange: currentMapByteRange,
        byteRange: pendingByteRange,
        key: currentKey,
      });
      hasExtInf = false;
      pendingDuration = 0;
      pendingDiscontinuity = false;
      pendingByteRange = undefined;
    }
  }

  for (const lvl of levels) {
    if (!lvl.audioUrl && lvl.audioGroup) {
      lvl.audioUrl = audioGroups.get(lvl.audioGroup);
    }
  }

  levels.sort((a, b) => b.bandwidth - a.bandwidth);
  levels.forEach((lvl, idx) => {
    lvl.index = idx;
  });

  return {
    isMaster,
    levels,
    segments,
    targetDuration,
    mediaSequence,
    isEndList,
    mapUri: currentMapUri,
  };
}
