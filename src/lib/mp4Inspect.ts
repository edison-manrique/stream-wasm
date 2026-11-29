export interface Mp4InitInfo {
  hasVideo: boolean;
  hasAudio: boolean;
  videoCodecs: string[];
  audioCodecs: string[];
  videoTimescale?: number;
  audioTimescale?: number;
  codecString: string;
}

function readU32(bytes: Uint8Array, offset: number): number {
  return (
    ((bytes[offset] << 24) |
      (bytes[offset + 1] << 16) |
      (bytes[offset + 2] << 8) |
      bytes[offset + 3]) >>>
    0
  );
}

function readFourCC(bytes: Uint8Array, offset: number): string {
  return String.fromCharCode(
    bytes[offset],
    bytes[offset + 1],
    bytes[offset + 2],
    bytes[offset + 3],
  );
}

function findBoxes(
  bytes: Uint8Array,
  start: number,
  end: number,
  targetType: string,
): Array<{ start: number; payloadStart: number; end: number }> {
  const results: Array<{ start: number; payloadStart: number; end: number }> = [];
  let pos = start;
  while (pos + 8 <= end) {
    let size = readU32(bytes, pos);
    const type = readFourCC(bytes, pos + 4);
    let headerSize = 8;
    if (size === 1) {
      if (pos + 16 > end) break;
      const hi = readU32(bytes, pos + 8);
      const lo = readU32(bytes, pos + 12);
      size = hi * 4294967296 + lo;
      headerSize = 16;
    } else if (size === 0) {
      size = end - pos;
    }
    if (size < headerSize || pos + size > end) break;
    const boxEnd = pos + size;
    if (type === targetType) {
      results.push({ start: pos, payloadStart: pos + headerSize, end: boxEnd });
    }
    pos = boxEnd;
  }
  return results;
}

function toHex2(n: number): string {
  return (n & 0xff).toString(16).padStart(2, '0');
}

export function looksLikeMpegTs(bytes: Uint8Array): boolean {
  if (bytes.byteLength >= 376) {
    return bytes[0] === 0x47 && bytes[188] === 0x47;
  }
  return bytes.byteLength >= 188 && bytes[0] === 0x47;
}

export function inspectMp4Init(bytes: Uint8Array): Mp4InitInfo | null {
  if (bytes.byteLength < 24) return null;
  const moovs = findBoxes(bytes, 0, bytes.byteLength, 'moov');
  if (moovs.length === 0) return null;

  const videoCodecs: string[] = [];
  const audioCodecs: string[] = [];
  let videoTimescale: number | undefined;
  let audioTimescale: number | undefined;

  for (const moov of moovs) {
    const traks = findBoxes(bytes, moov.payloadStart, moov.end, 'trak');
    for (const trak of traks) {
      const mdias = findBoxes(bytes, trak.payloadStart, trak.end, 'mdia');
      for (const mdia of mdias) {
        let handlerType = '';
        const hdlrs = findBoxes(bytes, mdia.payloadStart, mdia.end, 'hdlr');
        if (hdlrs.length > 0 && hdlrs[0].payloadStart + 12 <= hdlrs[0].end) {
          handlerType = readFourCC(bytes, hdlrs[0].payloadStart + 8);
        }
        let mdhdTimescale = 0;
        const mdhds = findBoxes(bytes, mdia.payloadStart, mdia.end, 'mdhd');
        if (mdhds.length > 0 && mdhds[0].payloadStart + 16 <= mdhds[0].end) {
          const mdhd = mdhds[0];
          const ver = bytes[mdhd.payloadStart];
          if (ver === 0 && mdhd.payloadStart + 16 <= mdhd.end) {
            mdhdTimescale = readU32(bytes, mdhd.payloadStart + 12);
          } else if (ver === 1 && mdhd.payloadStart + 24 <= mdhd.end) {
            mdhdTimescale = readU32(bytes, mdhd.payloadStart + 20);
          }
        }
        if (mdhdTimescale > 0) {
          if (handlerType === 'vide' && !videoTimescale) videoTimescale = mdhdTimescale;
          if (handlerType === 'soun' && !audioTimescale) audioTimescale = mdhdTimescale;
        }
        const minfs = findBoxes(bytes, mdia.payloadStart, mdia.end, 'minf');
        for (const minf of minfs) {
          const stbls = findBoxes(bytes, minf.payloadStart, minf.end, 'stbl');
          for (const stbl of stbls) {
            const stsds = findBoxes(bytes, stbl.payloadStart, stbl.end, 'stsd');
            for (const stsd of stsds) {
              // stsd payload: version(1) + flags(3) + entry_count(4) + sample entries
              let entryPos = stsd.payloadStart + 8;
              while (entryPos + 8 <= stsd.end) {
                const entrySize = readU32(bytes, entryPos);
                const entryType = readFourCC(bytes, entryPos + 4);
                if (entrySize < 8 || entryPos + entrySize > stsd.end) break;

                if (entryType === 'avc1' || entryType === 'avc3') {
                  // VisualSampleEntry has 78 bytes before nested boxes (86 total including size+type)
                  let parsedCodec = `${entryType}.4d401f`;
                  const innerStart = entryPos + 86;
                  if (innerStart < entryPos + entrySize) {
                    const avcCs = findBoxes(bytes, innerStart, entryPos + entrySize, 'avcC');
                    if (avcCs.length > 0 && avcCs[0].payloadStart + 4 <= avcCs[0].end) {
                      const p = avcCs[0].payloadStart;
                      parsedCodec = `${entryType}.${toHex2(bytes[p + 1])}${toHex2(bytes[p + 2])}${toHex2(bytes[p + 3])}`;
                    }
                  }
                  if (!videoCodecs.includes(parsedCodec)) videoCodecs.push(parsedCodec);
                } else if (entryType === 'hev1' || entryType === 'hvc1') {
                  if (!videoCodecs.includes(`${entryType}.1.6.L93.B0`)) {
                    videoCodecs.push(`${entryType}.1.6.L93.B0`);
                  }
                } else if (entryType === 'vp09' || entryType === 'av01') {
                  if (!videoCodecs.includes(entryType)) videoCodecs.push(entryType);
                } else if (entryType === 'mp4a') {
                  const mp4aCodec = 'mp4a.40.2';
                  if (!audioCodecs.includes(mp4aCodec)) audioCodecs.push(mp4aCodec);
                } else if (entryType === 'ac-3' || entryType === 'ec-3') {
                  if (!audioCodecs.includes(entryType)) audioCodecs.push(entryType);
                } else if (entryType === 'Opus' || entryType === 'opus') {
                  if (!audioCodecs.includes('opus')) audioCodecs.push('opus');
                } else if (handlerType === 'vide' && videoCodecs.length === 0) {
                  videoCodecs.push(entryType);
                } else if (handlerType === 'soun' && audioCodecs.length === 0) {
                  audioCodecs.push(entryType);
                }

                entryPos += entrySize;
              }
            }
          }
        }
      }
    }
  }

  const hasVideo = videoCodecs.length > 0;
  const hasAudio = audioCodecs.length > 0;
  if (!hasVideo && !hasAudio) return null;

  const all = [...videoCodecs, ...audioCodecs];
  const container = hasVideo ? 'video/mp4' : 'audio/mp4';
  return {
    hasVideo,
    hasAudio,
    videoCodecs,
    audioCodecs,
    videoTimescale,
    audioTimescale,
    codecString: `${container}; codecs="${all.join(',')}"`,
  };
}

export function inspectMp4FragmentBaseTimeSec(bytes: Uint8Array, timescale: number): number | null {
  if (timescale <= 0 || bytes.byteLength < 16) return null;
  const moofs = findBoxes(bytes, 0, bytes.byteLength, 'moof');
  if (moofs.length === 0) return null;

  for (const moof of moofs) {
    const trafs = findBoxes(bytes, moof.payloadStart, moof.end, 'traf');
    for (const traf of trafs) {
      const tfdts = findBoxes(bytes, traf.payloadStart, traf.end, 'tfdt');
      for (const tfdt of tfdts) {
        const version = bytes[tfdt.payloadStart];
        if (version === 0 && tfdt.payloadStart + 8 <= tfdt.end) {
          return readU32(bytes, tfdt.payloadStart + 4) / timescale;
        }
        if (version === 1 && tfdt.payloadStart + 12 <= tfdt.end) {
          const hi = readU32(bytes, tfdt.payloadStart + 4);
          const lo = readU32(bytes, tfdt.payloadStart + 8);
          return (hi * 4294967296 + lo) / timescale;
        }
      }
    }
  }
  return null;
}

function isAudioCodecToken(codec: string): boolean {
  const lower = codec.trim().toLowerCase();
  return (
    lower.startsWith('mp4a') ||
    lower.startsWith('ac-3') ||
    lower.startsWith('ec-3') ||
    lower === 'opus' ||
    lower.startsWith('flac')
  );
}

export function resolveCmafCodecString(
  initBytes: Uint8Array | null,
  declaredCodecs?: string,
): string {
  const info = initBytes ? inspectMp4Init(initBytes) : null;
  const declaredTokens = (declaredCodecs || '')
    .split(',')
    .map((t) => t.trim())
    .filter(Boolean);

  if (info) {
    const declaredVideo = declaredTokens.filter((t) => !isAudioCodecToken(t));
    const declaredAudio = declaredTokens.filter((t) => isAudioCodecToken(t));
    const resolvedTokens: string[] = [];

    if (info.hasVideo) {
      if (declaredVideo.length > 0) {
        resolvedTokens.push(declaredVideo[0]);
      } else {
        resolvedTokens.push(...info.videoCodecs);
      }
    }
    if (info.hasAudio) {
      if (declaredAudio.length > 0) {
        resolvedTokens.push(declaredAudio[0]);
      } else {
        resolvedTokens.push(...info.audioCodecs);
      }
    }

    const container = info.hasVideo ? 'video/mp4' : 'audio/mp4';
    return `${container}; codecs="${resolvedTokens.join(',')}"`;
  }

  if (declaredTokens.length > 0) {
    const hasVideo = declaredTokens.some((t) => !isAudioCodecToken(t));
    return `${hasVideo ? 'video/mp4' : 'audio/mp4'}; codecs="${declaredTokens.join(',')}"`;
  }

  return 'video/mp4; codecs="avc1.640028,mp4a.40.2"';
}

function mapSingleCodecToken(token: string): string {
  const lower = token.trim().toLowerCase();
  if (!lower) return '';
  if (lower.startsWith('avc1') || lower.startsWith('avc3') || lower.includes('h264')) return 'H.264';
  if (lower.startsWith('hev1') || lower.startsWith('hvc1') || lower.includes('hevc') || lower.includes('h265')) {
    return 'H.265';
  }
  if (lower.startsWith('av01') || lower.includes('av1')) return 'AV1';
  if (lower.startsWith('vp09') || lower.startsWith('vp9')) return 'VP9';
  if (lower.startsWith('vp08') || lower.startsWith('vp8')) return 'VP8';
  if (lower.startsWith('mp4a')) return 'AAC';
  if (lower.startsWith('ec-3') || lower.startsWith('ec3')) return 'E-AC-3';
  if (lower.startsWith('ac-3') || lower.startsWith('ac3')) return 'AC-3';
  if (lower.startsWith('opus')) return 'Opus';
  if (lower.startsWith('flac')) return 'FLAC';
  if (lower.startsWith('mp3') || lower.startsWith('.mp3')) return 'MP3';
  return token.trim().split('.')[0].toUpperCase();
}

export function formatStreamCodecLabel(codecInput?: string, fallback = 'H.264 · AAC'): string {
  const raw = (codecInput || '').trim();
  if (!raw) return fallback;

  const match = raw.match(/codecs\s*=\s*"([^"]+)"/i) || raw.match(/codecs\s*=\s*([^\s;]+)/i);
  const codecPart = match ? match[1] : raw;

  const rawTokens = codecPart
    .split(',')
    .map((t) => t.trim())
    .filter(Boolean);

  if (rawTokens.length === 0) return fallback;

  const videoNames: string[] = [];
  const audioNames: string[] = [];

  for (const tok of rawTokens) {
    const label = mapSingleCodecToken(tok);
    if (!label) continue;
    if (isAudioCodecToken(tok) || label === 'MP3') {
      if (!audioNames.includes(label)) audioNames.push(label);
    } else {
      if (!videoNames.includes(label)) videoNames.push(label);
    }
  }

  const combined = [...videoNames, ...audioNames];
  return combined.length > 0 ? combined.join(' · ') : fallback;
}

const STRICT_UNSUPPORTED_VIDEO_REGEX = /^(hev1|hvc1|dvh1|dvhe|vp0?8|vp0?9|av01|theo)/i;
const STRICT_UNSUPPORTED_AUDIO_REGEX = /^(ac-3|ec-3|dts[cehl]?|mlpa|opus|flac)/i;

export function selectSupportedSourceBufferCodec(
  kind: 'video' | 'audio',
  codecString: string,
  isTypeSupported: (mime: string) => boolean,
): string | null {
  const trimmed = codecString.trim();
  if (trimmed && isTypeSupported(trimmed)) {
    return trimmed;
  }

  if (trimmed) {
    const match = trimmed.match(/codecs\s*=\s*"([^"]+)"/i) || trimmed.match(/codecs\s*=\s*([^\s;]+)/i);
    const rawTokens = (match ? match[1] : trimmed)
      .split(',')
      .map((t) => t.trim())
      .filter(Boolean);

    const hasStrictVideo = rawTokens.some((t) => STRICT_UNSUPPORTED_VIDEO_REGEX.test(t));
    const hasStrictAudio = rawTokens.some((t) => STRICT_UNSUPPORTED_AUDIO_REGEX.test(t));
    if (hasStrictVideo || (kind === 'audio' && hasStrictAudio)) {
      return null;
    }
  }

  const fallbacks =
    kind === 'audio'
      ? ['audio/mp4; codecs="mp4a.40.2"', 'audio/mp4; codecs="mp4a.40.5"']
      : [
          'video/mp4; codecs="avc1.640028,mp4a.40.2"',
          'video/mp4; codecs="avc1.42E01E,mp4a.40.2"',
          'video/mp4; codecs="avc1.4d4028"',
          'video/mp4; codecs="avc1.42E01E"',
          'video/mp4; codecs="mp4a.40.2"',
        ];

  return fallbacks.find((c) => isTypeSupported(c)) ?? null;
}


