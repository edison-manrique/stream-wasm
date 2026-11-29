import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { HlsWasmEngine, WasmErrorFlag } from './hlsWasm';
import { parseHlsManifest, parseM3uPlaylist } from './m3uParser';
import { getChannelNowNext, parseXmltv, parseXmltvTimestamp } from './epgParser';
import {
  addHiddenChannel,
  mergeFavoriteChannels,
  parseFavoritesImport,
  removeHiddenChannelByUrl,
  reorderFavoriteChannels,
  serializeFavoritesM3u,
  toggleFavoriteChannel,
} from './favorites';

function buildTsPacket(pid: number, pusi: boolean, payload: Uint8Array, continuity = 0): Uint8Array {
  const pkt = new Uint8Array(188);
  pkt.fill(0xFF);
  pkt[0] = 0x47;
  pkt[1] = ((pusi ? 0x40 : 0x00) | ((pid >> 8) & 0x1F)) & 0xFF;
  pkt[2] = pid & 0xFF;
  pkt[3] = 0x10 | (continuity & 0x0F); // payload only
  const copyLen = Math.min(payload.length, 184);
  pkt.set(payload.subarray(0, copyLen), 4);
  return pkt;
}

function buildSyntheticMpegTsSegment(): Uint8Array {
  // 1. PAT: program 1 -> PMT PID 0x1000
  const patPayload = new Uint8Array([
    0x00, // pointer_field
    0x00, // table_id PAT
    0xB0, 0x0D, // section_length = 13
    0x00, 0x01, // transport_stream_id
    0xC1, 0x00, 0x00, // version, sec, last_sec
    0x00, 0x01, // program_number = 1
    0xF0, 0x00, // PMT PID = 0x1000
    0x00, 0x00, 0x00, 0x00, // CRC placeholder
  ]);
  const patPkt = buildTsPacket(0x0000, true, patPayload, 0);

  // 2. PMT: video H.264 (0x1B) on PID 0x0100, audio AAC (0x0F) on PID 0x0101
  const pmtPayload = new Uint8Array([
    0x00, // pointer_field
    0x02, // table_id PMT
    0xB0, 0x17, // section_length = 23
    0x00, 0x01, // program_number = 1
    0xC1, 0x00, 0x00,
    0xE1, 0x00, // PCR PID
    0xF0, 0x00, // program_info_length = 0
    0x1B, 0xE1, 0x00, 0xF0, 0x00, // H.264 on PID 0x0100
    0x0F, 0xE1, 0x01, 0xF0, 0x00, // AAC on PID 0x0101
    0x00, 0x00, 0x00, 0x00, // CRC placeholder
  ]);
  const pmtPkt = buildTsPacket(0x1000, true, pmtPayload, 0);

  // 3. Video PES: PTS = 90000 (1.0s) + SPS (640x360 Baseline) + PPS + IDR slice
  // SPS RBSP for 640x360: profile=66 (0x42), compat=0xE0, level=30 (0x1E), 40x23 MBs => 640x368 cropped to 640x360
  const sps = [0x67, 0x42, 0xE0, 0x1E, 0xDA, 0x02, 0x80, 0xBF, 0xE5, 0x84];
  const pps = [0x68, 0xCE, 0x3C, 0x80];
  const idr = [0x65, 0x88, 0x84, 0x21, 0xA0];
  const annexB = [
    0x00, 0x00, 0x00, 0x01, ...sps,
    0x00, 0x00, 0x00, 0x01, ...pps,
    0x00, 0x00, 0x00, 0x01, ...idr,
  ];
  const videoPes = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, // stream_id video
    0x00, 0x00, // length
    0x80, 0x80, 0x05, // PTS flag
    0x21, 0x00, 0x05, 0xBF, 0x21, // PTS = 90000 (0x00015F90 -> encoded)
    ...annexB,
  ]);
  const videoPkt = buildTsPacket(0x0100, true, videoPes, 0);

  // 4. Audio PES: AAC-LC 48kHz Stereo ADTS frame (profile=2, freqIdx=3, chan=2, frameLen=12)
  const adtsFrame = [
    0xFF, 0xF1, // sync + MPEG-4 + no CRC
    0x4C, // profile-1 (1=AAC-LC -> bits 01) + freqIdx 3 (0011) + priv(0) + chan high(0)
    0x80, // chan low (10 -> 2ch) + flags
    0x01, // frameLen bits (total 12 = 0x00C -> (0<<11)|(0x01<<3)|0x4? wait: 12>>3=1, 12&7=4 -> 4<<5 = 0x80)
    0x9F, 0xFC, // buffer fullness
    0x21, 0x10, 0x04, 0x60, 0x8C, // 5 bytes raw AAC payload
  ];
  // Verify 13-bit frameLen in ADTS: ((b3 & 0x03) << 11) | (b4 << 3) | (b5 >> 5)
  // b3=0x80 -> 0, b4=0x01 -> 8, b5=0x80 -> 4 => 8+4 = 12 bytes!
  adtsFrame[5] = 0x80 | 0x1F;
  const audioPes = new Uint8Array([
    0x00, 0x00, 0x01, 0xC0,
    0x00, 0x00,
    0x80, 0x80, 0x05,
    0x21, 0x00, 0x05, 0xBF, 0x21,
    ...adtsFrame,
  ]);
  const audioPkt = buildTsPacket(0x0101, true, audioPes, 0);

  const out = new Uint8Array(188 * 4);
  out.set(patPkt, 0);
  out.set(pmtPkt, 188);
  out.set(videoPkt, 376);
  out.set(audioPkt, 564);
  return out;
}

function containsFourCC(bytes: Uint8Array, fourcc: string): boolean {
  const target = Buffer.from(fourcc, 'ascii');
  return Buffer.from(bytes).includes(target);
}

test('AssemblyScript WASM Engine computes standard IEEE CRC32', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const wasmBytes = fs.readFileSync(wasmPath);
  const engine = await HlsWasmEngine.create(wasmBytes);

  const input = new TextEncoder().encode('123456789');
  assert.equal(engine.crc32(input), 0xCBF43926);
});

test('AssemblyScript WASM Engine demuxes MPEG-TS and remuxes valid fMP4 init + media segments', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const wasmBytes = fs.readFileSync(wasmPath);
  const engine = await HlsWasmEngine.create(wasmBytes);

  const tsSegment = buildSyntheticMpegTsSegment();
  const result = engine.remuxTsSegment(tsSegment);

  assert.equal(result.hasOutput, true);
  assert.ok(result.initSegment && result.initSegment.byteLength > 40);
  assert.ok(result.mediaSegment && result.mediaSegment.byteLength > 40);

  assert.equal(result.stats.videoPid, 0x0100);
  assert.equal(result.stats.audioPid, 0x0101);
  assert.equal(result.stats.sampleRate, 48000);
  assert.equal(result.stats.channels, 2);
  assert.equal(result.stats.keyframeCount, 1);
  assert.equal(result.stats.processedPackets, 4);

  assert.equal(containsFourCC(result.initSegment!, 'ftyp'), true);
  assert.equal(containsFourCC(result.initSegment!, 'moov'), true);
  assert.equal(containsFourCC(result.initSegment!, 'avc1'), true);
  assert.equal(containsFourCC(result.initSegment!, 'avcC'), true);
  assert.equal(containsFourCC(result.initSegment!, 'mp4a'), true);
  assert.equal(containsFourCC(result.initSegment!, 'esds'), true);

  assert.equal(containsFourCC(result.mediaSegment!, 'moof'), true);
  assert.equal(containsFourCC(result.mediaSegment!, 'tfdt'), true);
  assert.equal(containsFourCC(result.mediaSegment!, 'trun'), true);
  assert.equal(containsFourCC(result.mediaSegment!, 'mdat'), true);
});

test('AssemblyScript WASM Engine remuxes raw AAC ADTS HLS audio segments (Radio M3U)', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const wasmBytes = fs.readFileSync(wasmPath);
  const engine = await HlsWasmEngine.create(wasmBytes);

  // ID3v2 header (10 bytes + 2 bytes body = 12 bytes total) followed by 1 ADTS AAC-LC 48kHz stereo frame
  const adtsFrame = new Uint8Array([
    0xFF, 0xF1,
    0x4C,
    0x80,
    0x01,
    0x9F, 0xFC,
    0x21, 0x10, 0x04, 0x60, 0x8C,
  ]);
  const aacSegment = new Uint8Array(12 + adtsFrame.length);
  aacSegment[0] = 0x49; // 'I'
  aacSegment[1] = 0x44; // 'D'
  aacSegment[2] = 0x33; // '3'
  aacSegment[3] = 0x04;
  aacSegment[9] = 0x02; // syncsafe length = 2 bytes
  aacSegment.set(adtsFrame, 12);

  const result = engine.remuxAacSegment(aacSegment);
  assert.equal(result.hasOutput, true);
  assert.equal(result.stats.videoPid, -1);
  assert.ok(result.stats.audioPid >= 0);
  assert.equal(result.stats.sampleRate, 48000);
  assert.equal(result.stats.channels, 2);
  assert.equal(containsFourCC(result.initSegment!, 'ftyp'), true);
  assert.equal(containsFourCC(result.initSegment!, 'mp4a'), true);
  assert.equal(containsFourCC(result.initSegment!, 'esds'), true);
  assert.equal(containsFourCC(result.initSegment!, 'avc1'), false);
  assert.equal(containsFourCC(result.mediaSegment!, 'moof'), true);
  assert.equal(containsFourCC(result.mediaSegment!, 'mdat'), true);

  assert.equal(engine.crc32(new TextEncoder().encode('123456789')), 0xCBF43926);

  const bins = new Uint8Array(64).fill(180);
  // Verificar que computeSpectrumBars soporta buffer reutilizable sin reasignar y clamping
  const reusableOut = new Float32Array(16);
  const returned = engine.computeSpectrumBars(bins, 16, reusableOut);
  assert.equal(returned, reusableOut);
  assert.ok(reusableOut[0] > 0.35 && reusableOut[0] <= 1.0);
  const bars2 = engine.computeSpectrumBars(bins, 16);
  assert.ok(bars2[0] > reusableOut[0] && bars2[0] <= 1.0);

  engine.secureWipe();
  assert.equal(engine.crc32(new TextEncoder().encode('123456789')), 0xCBF43926);

  // Verificar que el Arena soporta buffers > 8 MiB (ej. 1080p high bitrate hasta 16 MiB)
  assert.doesNotThrow(() => {
    const nineMb = new Uint8Array(9 * 1024 * 1024);
    assert.equal(typeof engine.crc32(nineMb), 'number');
  });
});

test('M3U parser extracts channels, iptv-org metadata, and Radio audio-only entries', () => {
  const raw = `#EXTM3U url-tvg="https://epg.example.com/guide.xml"
#EXTINF:-1 tvg-id="cine.1" tvg-chno="12" tvg-logo="https://img.example.com/1.png" group-title="Cine;Estrenos",Canal Cine Uno (1080p)
#EXTVLCOPT:http-user-agent=Canalux/1.0
https://stream.example.com/cine1/playlist.m3u8
#EXTGRP:Noticias
#EXTINF:-1 tvg-id="news.24",Noticias 24H [Geo-blocked]
https://stream.example.com/news/master.m3u8
#EXTINF:-1 tvg-id="radio.1" radio="true" group-title="Radio;Ambient",Groove Salad FM
https://ice1.somafm.com/groovesalad-128-mp3
#EXTINF:-1 group-title="Música",Emisora Directa AAC
https://radio.example.com/live/stream.aac`;

  const parsed = parseM3uPlaylist(raw);
  assert.equal(parsed.epgUrl, 'https://epg.example.com/guide.xml');
  assert.equal(parsed.channels.length, 4);

  assert.equal(parsed.channels[0].number, '12');
  assert.equal(parsed.channels[0].group, 'Cine');
  assert.equal(parsed.channels[0].name, 'Canal Cine Uno (1080p)');
  assert.equal(parsed.channels[0].mediaType, 'tv');

  assert.equal(parsed.channels[1].group, 'Noticias');
  assert.equal(parsed.channels[1].mediaType, 'tv');

  assert.equal(parsed.channels[2].group, 'Radio');
  assert.equal(parsed.channels[2].mediaType, 'radio');

  assert.equal(parsed.channels[3].mediaType, 'radio');
});

test('HLS manifest parser handles master variants and media segments with relative URLs', () => {
  const master = `#EXTM3U
#EXT-X-STREAM-INF:BANDWIDTH=1200000,RESOLUTION=1280x720,CODECS="avc1.4d401f,mp4a.40.2"
720p/index.m3u8
#EXT-X-STREAM-INF:BANDWIDTH=4500000,RESOLUTION=1920x1080
1080p/index.m3u8`;

  const parsedMaster = parseHlsManifest(master, 'https://cdn.example.com/live/master.m3u8');
  assert.equal(parsedMaster.isMaster, true);
  assert.equal(parsedMaster.levels.length, 2);
  assert.equal(parsedMaster.levels[0].height, 1080);
  assert.equal(parsedMaster.levels[0].url, 'https://cdn.example.com/live/1080p/index.m3u8');

  const media = `#EXTM3U
#EXT-X-TARGETDURATION:4
#EXT-X-MEDIA-SEQUENCE:40
#EXT-X-MAP:URI="init.mp4"
#EXTINF:4.0,
seg40.m4s
#EXTINF:4.0,
seg41.m4s`;

  const parsedMedia = parseHlsManifest(media, 'https://cdn.example.com/live/1080p/index.m3u8');
  assert.equal(parsedMedia.isMaster, false);
  assert.equal(parsedMedia.isEndList, false);
  assert.equal(parsedMedia.segments.length, 2);
  assert.equal(parsedMedia.segments[0].sequence, 40);
  assert.equal(parsedMedia.segments[0].mapUri, 'https://cdn.example.com/live/1080p/init.mp4');
  assert.equal(parsedMedia.segments[1].uri, 'https://cdn.example.com/live/1080p/seg41.m4s');
});

test('XMLTV parser and live EPG lookup compute current, next, and progress percentage', () => {
  const xml = `<tv>
    <programme start="20261126140000 +0000" stop="20261126150000 +0000" channel="cine.1">
      <title>Película de Tarde</title>
      <desc>Drama clásico en alta definición.</desc>
    </programme>
    <programme start="20261126150000 +0000" stop="20261126160000 +0000" channel="cine.1">
      <title>Noticiario Cultural</title>
    </programme>
  </tv>`;

  const programmes = parseXmltv(xml);
  assert.equal(programmes.length, 2);

  const nowMs = parseXmltvTimestamp('20261126143000 +0000');
  const nowNext = getChannelNowNext(
    programmes,
    { id: 'c1', number: '001', name: 'Cine 1', url: 'https://x.m3u8', group: 'Cine', tvgId: 'cine.1', mediaType: 'tv' },
    nowMs,
  );

  assert.equal(nowNext.current?.title, 'Película de Tarde');
  assert.equal(nowNext.next?.title, 'Noticiario Cultural');
  assert.equal(Math.round(nowNext.progressPercent), 50);
  assert.equal(nowNext.remainingMinutes, 30);
});

test('Favorites support cross-list persistence, reordering, M3U export, and JSON/M3U import', () => {
  const ch1 = {
    id: 'ch1',
    number: '001',
    name: 'Canal Uno',
    url: 'https://stream.example.com/1.m3u8',
    group: 'Noticias',
    tvgId: 'uno.pe',
    logo: 'https://img.example.com/1.png',
    mediaType: 'tv' as const,
  };
  const ch2 = {
    id: 'ch2',
    number: '002',
    name: 'Radio Sol',
    url: 'https://radio.example.com/live.aac',
    group: 'Radio',
    mediaType: 'radio' as const,
  };

  let favs = toggleFavoriteChannel([], ch1);
  favs = toggleFavoriteChannel(favs, ch2);
  assert.equal(favs.length, 2);

  // Reorder ch2 before ch1
  favs = reorderFavoriteChannels(favs, ch2.url, ch1.url);
  assert.equal(favs[0].url, ch2.url);
  assert.equal(favs[1].url, ch1.url);

  // Export M3U and import back
  const m3uText = serializeFavoritesM3u(favs);
  assert.ok(m3uText.includes('#EXTM3U'));
  assert.ok(m3uText.includes('radio="true"'));

  const importedFromM3u = parseFavoritesImport(m3uText);
  assert.equal(importedFromM3u.length, 2);
  assert.equal(importedFromM3u[0].url, ch2.url);
  assert.equal(importedFromM3u[0].mediaType, 'radio');
  assert.equal(importedFromM3u[1].tvgId, 'uno.pe');

  // Import JSON with duplicate + new channel
  const jsonPayload = JSON.stringify([
    ch1,
    { name: 'Canal Tres', url: 'https://stream.example.com/3.m3u8', group: 'Cine' },
  ]);
  const importedFromJson = parseFavoritesImport(jsonPayload);
  const merged = mergeFavoriteChannels(favs, importedFromJson);
  assert.equal(merged.length, 3);
  assert.equal(merged[2].name, 'Canal Tres');
});

test('Hidden channels never hide favorites, do not duplicate, and unhide when added to favorites', () => {
  const chFav = {
    id: 'fav1',
    number: '001',
    name: 'Fav Uno',
    url: 'https://stream.example.com/fav.m3u8',
    group: 'General',
    mediaType: 'tv' as const,
  };
  const chDead = {
    id: 'dead1',
    number: '002',
    name: 'Dead Channel',
    url: 'https://stream.example.com/dead.m3u8',
    group: 'Noticias',
    mediaType: 'tv' as const,
  };

  const favs = [chFav];
  // Failing a favorite must NOT add it to hidden
  let hidden = addHiddenChannel([], chFav, favs);
  assert.equal(hidden.length, 0);

  // Failing a non-favorite adds it once to hidden
  hidden = addHiddenChannel(hidden, chDead, favs);
  assert.equal(hidden.length, 1);

  // Re-failing an already hidden channel must not duplicate or fail
  hidden = addHiddenChannel(hidden, chDead, favs);
  assert.equal(hidden.length, 1);

  // Adding a hidden channel to favorites removes it from hidden
  const nextFavs = toggleFavoriteChannel(favs, chDead);
  hidden = removeHiddenChannelByUrl(hidden, chDead.url);
  assert.equal(nextFavs.length, 2);
  assert.equal(hidden.length, 0);
});

import {
  formatStreamCodecLabel,
  inspectMp4FragmentBaseTimeSec,
  inspectMp4Init,
  looksLikeMpegTs,
  resolveCmafCodecString,
  selectSupportedSourceBufferCodec,
} from './mp4Inspect';

test('MP4 init inspector detects video-only vs muxed tracks and narrows CMAF codec strings', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const wasmBytes = fs.readFileSync(wasmPath);
  const engine = await HlsWasmEngine.create(wasmBytes);

  // Build muxed init segment via WASM
  const muxedResult = engine.remuxTsSegment(buildSyntheticMpegTsSegment());
  assert.ok(muxedResult.initSegment);
  const muxedInfo = inspectMp4Init(muxedResult.initSegment!);
  assert.ok(muxedInfo);
  assert.equal(muxedInfo!.hasVideo, true);
  assert.equal(muxedInfo!.hasAudio, true);
  assert.equal(
    resolveCmafCodecString(muxedResult.initSegment!, 'avc1.4d4028,mp4a.40.2'),
    'video/mp4; codecs="avc1.4d4028,mp4a.40.2"',
  );

  // Build video-only TS segment (PMT declares audio PID 0x0101, but 0 audio packets exist)
  const fullTs = buildSyntheticMpegTsSegment();
  const videoOnlyTs = fullTs.subarray(0, 188 * 3); // PAT + PMT + Video only
  engine.reset();
  const vOnlyResult = engine.remuxTsSegment(videoOnlyTs);
  assert.equal(vOnlyResult.hasOutput, true);
  assert.equal(vOnlyResult.stats.audioPid, -1);
  assert.equal(vOnlyResult.codecString.includes('mp4a'), false);
  assert.ok(vOnlyResult.initSegment);

  const vOnlyInfo = inspectMp4Init(vOnlyResult.initSegment!);
  assert.ok(vOnlyInfo);
  assert.equal(vOnlyInfo!.hasVideo, true);
  assert.equal(vOnlyInfo!.hasAudio, false);
  // Master playlist claiming avc1.4d4028,mp4a.40.2 against a video-only init must narrow to avc1 only
  assert.equal(
    resolveCmafCodecString(vOnlyResult.initSegment!, 'avc1.4d4028,mp4a.40.2'),
    'video/mp4; codecs="avc1.4d4028"',
  );
  assert.equal(looksLikeMpegTs(fullTs), true);
  assert.equal(looksLikeMpegTs(vOnlyResult.initSegment!), false);
});

test('formatStreamCodecLabel returns readable video and audio formats', () => {
  assert.equal(
    formatStreamCodecLabel('video/mp4; codecs="avc1.4D4028,mp4a.40.2"'),
    'H.264 · AAC',
  );
  assert.equal(
    formatStreamCodecLabel('video/mp4; codecs="hev1.1.6.L93.B0,ec-3"'),
    'H.265 · E-AC-3',
  );
  assert.equal(
    formatStreamCodecLabel('video/mp4; codecs="avc1.4D401E"'),
    'H.264',
  );
  assert.equal(
    formatStreamCodecLabel('audio/mp4; codecs="mp4a.40.2"'),
    'AAC',
  );
  assert.equal(
    formatStreamCodecLabel('av01.0.04M.08, opus'),
    'AV1 · Opus',
  );
});

test('WASM Engine suppresses video frames arriving before first SPS/PPS instead of emitting broken avcC', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const wasmBytes = fs.readFileSync(wasmPath);
  const engine = await HlsWasmEngine.create(wasmBytes);

  const patPayload = new Uint8Array([
    0x00, 0x00, 0xB0, 0x0D, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0x00, 0x01, 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00,
  ]);
  const pmtPayload = new Uint8Array([
    0x00, 0x02, 0xB0, 0x12, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0xE1, 0x00, 0xF0, 0x00,
    0x1B, 0xE1, 0x00, 0xF0, 0x00,
    0x00, 0x00, 0x00, 0x00,
  ]);
  // IDR slice WITHOUT preceding SPS/PPS
  const videoNoSps = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0x80, 0x05,
    0x21, 0x00, 0x05, 0xBF, 0x21,
    0x00, 0x00, 0x00, 0x01, 0x65, 0x88, 0x84, 0x21, 0xA0,
  ]);
  const ts = new Uint8Array(188 * 3);
  ts.set(buildTsPacket(0x0000, true, patPayload, 0), 0);
  ts.set(buildTsPacket(0x1000, true, pmtPayload, 0), 188);
  ts.set(buildTsPacket(0x0100, true, videoNoSps, 0), 376);

  const res = engine.remuxTsSegment(ts);
  assert.equal(res.hasOutput, false);
  assert.equal(res.initSegment, null);
});

test('HLS manifest parser supports EXT-X-MEDIA audio, EXT-X-BYTERANGE, and EXT-X-KEY', () => {
  const master = `#EXTM3U
#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID="aac",NAME="Español",DEFAULT=YES,URI="audio/es.m3u8"
#EXT-X-STREAM-INF:BANDWIDTH=2800000,RESOLUTION=1920x1080,CODECS="avc1.4d4028,mp4a.40.2",AUDIO="aac"
video/1080p.m3u8`;

  const parsedMaster = parseHlsManifest(master, 'https://cdn.example.com/live/master.m3u8');
  assert.equal(parsedMaster.isMaster, true);
  assert.equal(parsedMaster.levels.length, 1);
  assert.equal(parsedMaster.levels[0].audioGroup, 'aac');
  assert.equal(parsedMaster.levels[0].audioUrl, 'https://cdn.example.com/live/audio/es.m3u8');

  const media = `#EXTM3U
#EXT-X-TARGETDURATION:4
#EXT-X-MAP:URI="init.mp4",BYTERANGE="720@0"
#EXT-X-KEY:METHOD=AES-128,URI="https://keys.example.com/k.bin",IV=0x00000000000000000000000000000001
#EXTINF:4.0,
#EXT-X-BYTERANGE:1024@720
seg0.m4s`;

  const parsedMedia = parseHlsManifest(media, 'https://cdn.example.com/live/1080p.m3u8');
  assert.equal(parsedMedia.segments.length, 1);
  assert.deepEqual(parsedMedia.segments[0].mapByteRange, { length: 720, offset: 0 });
  assert.deepEqual(parsedMedia.segments[0].byteRange, { length: 1024, offset: 720 });
  assert.equal(parsedMedia.segments[0].key?.method, 'AES-128');
  assert.equal(parsedMedia.segments[0].key?.uri, 'https://keys.example.com/k.bin');
});

test('WASM Engine extracts 90kHz PTS from ID3v2.4 PRIV transportStreamTimestamp on raw ADTS AAC segments', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const wasmBytes = fs.readFileSync(wasmPath);
  const engine = await HlsWasmEngine.create(wasmBytes);

  // Build ID3v2.4 PRIV frame: "com.apple.streaming.transportStreamTimestamp\0" (45 bytes) + 8-byte BE PTS (900000 = 10.0s)
  const owner = Buffer.from('com.apple.streaming.transportStreamTimestamp\0', 'ascii');
  assert.equal(owner.length, 45);
  const tsBytes = new Uint8Array(8);
  new DataView(tsBytes.buffer).setBigUint64(0, 900000n, false); // 10,000 ms

  const framePayloadLen = owner.length + tsBytes.length; // 53
  const privFrame = new Uint8Array(10 + framePayloadLen);
  privFrame.set(Buffer.from('PRIV', 'ascii'), 0);
  privFrame[7] = framePayloadLen & 0x7f;
  privFrame.set(owner, 10);
  privFrame.set(tsBytes, 10 + owner.length);

  const adtsFrame = new Uint8Array([
    0xFF, 0xF1, 0x4C, 0x80, 0x01, 0x9F, 0xFC,
    0x21, 0x10, 0x04, 0x60, 0x8C,
  ]);

  const id3Size = privFrame.length; // 63
  const segment = new Uint8Array(10 + id3Size + adtsFrame.length);
  segment[0] = 0x49; // I
  segment[1] = 0x44; // D
  segment[2] = 0x33; // 3
  segment[3] = 0x04; // v2.4
  segment[9] = id3Size & 0x7f;
  segment.set(privFrame, 10);
  segment.set(adtsFrame, 10 + id3Size);

  const result = engine.remuxAacSegment(segment);
  assert.equal(result.hasOutput, true);
  assert.equal(Math.round(result.stats.firstPtsMs), 10000);
  assert.ok(result.stats.lastPtsMs > 10000);

  const initInfo = inspectMp4Init(result.initSegment!);
  assert.ok(initInfo?.audioTimescale && initInfo.audioTimescale > 0);
  const fragTime = inspectMp4FragmentBaseTimeSec(result.mediaSegment!, initInfo!.audioTimescale!);
  assert.ok(fragTime !== null && Math.abs(fragTime - 10) < 0.05);
});

test('WASM Engine rebuilds initSegment if audio appears in a subsequent TS segment', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const wasmBytes = fs.readFileSync(wasmPath);
  const engine = await HlsWasmEngine.create(wasmBytes);

  const fullTs = buildSyntheticMpegTsSegment();
  const videoOnlyTs = fullTs.subarray(0, 188 * 3);

  const seg1 = engine.remuxTsSegment(videoOnlyTs);
  assert.equal(seg1.hasOutput, true);
  assert.ok(seg1.initSegment);
  assert.equal(inspectMp4Init(seg1.initSegment!)?.hasAudio, false);

  const seg2 = engine.remuxTsSegment(fullTs);
  assert.equal(seg2.hasOutput, true);
  assert.ok(seg2.initSegment, 'initSegment must be rebuilt when audio track first appears');
  const updatedInfo = inspectMp4Init(seg2.initSegment!);
  assert.equal(updatedInfo?.hasVideo, true);
  assert.equal(updatedInfo?.hasAudio, true);
  assert.equal(updatedInfo?.videoTimescale, 90000);
  const vFragTime = inspectMp4FragmentBaseTimeSec(seg2.mediaSegment!, updatedInfo!.videoTimescale!);
  assert.ok(vFragTime !== null && Math.abs(vFragTime - 1.0) < 0.05);
});

import {
  computeBufferedAhead,
  createLiveTrackCursor,
  findGapJumpTarget,
  seedInitialLiveWindow,
  selectNewLiveSegments,
} from './hlsTimeline';

test('Live HLS cursor ignores stale CDN edge manifests with skipped earlier segments', () => {
  const cursor = createLiveTrackCursor();
  const initialManifest = [
    { uri: 'https://cdn.example.com/seg-45247.ts', sequence: 45247 },
    { uri: 'https://cdn.example.com/seg-45248.ts', sequence: 45248 },
    { uri: 'https://cdn.example.com/seg-45249.ts', sequence: 45249 },
    { uri: 'https://cdn.example.com/seg-45250.ts', sequence: 45250 },
  ];

  // Initial playback starts at index 2 (45249, 45250), skipping 45247 & 45248
  const seeded = seedInitialLiveWindow(initialManifest, 2, cursor);
  assert.deepEqual(seeded.map((s) => s.sequence), [45249, 45250]);

  // Poll #1 hits a stale CDN edge serving older segments 45246..45249 -> must yield 0 segments!
  const stalePollOverlap = [
    { uri: 'https://cdn.example.com/seg-45246.ts', sequence: 45246 },
    { uri: 'https://cdn.example.com/seg-45247.ts', sequence: 45247 },
    { uri: 'https://cdn.example.com/seg-45248.ts', sequence: 45248 },
    { uri: 'https://cdn.example.com/seg-45249.ts', sequence: 45249 },
  ];
  assert.deepEqual(selectNewLiveSegments(stalePollOverlap, cursor), []);

  // Poll #2 hits an even older CDN edge with zero URI overlap (45243..45245) -> still rejected!
  const stalePollNoOverlap = [
    { uri: 'https://cdn.example.com/seg-45243.ts', sequence: 45243 },
    { uri: 'https://cdn.example.com/seg-45244.ts', sequence: 45244 },
    { uri: 'https://cdn.example.com/seg-45245.ts', sequence: 45245 },
  ];
  assert.deepEqual(selectNewLiveSegments(stalePollNoOverlap, cursor), []);

  // Poll #3 advances cleanly to 45251 & 45252 -> returns only 45251, 45252
  const normalPoll = [
    { uri: 'https://cdn.example.com/seg-45249.ts', sequence: 45249 },
    { uri: 'https://cdn.example.com/seg-45250.ts', sequence: 45250 },
    { uri: 'https://cdn.example.com/seg-45251.ts', sequence: 45251 },
    { uri: 'https://cdn.example.com/seg-45252.ts', sequence: 45252 },
  ];
  assert.deepEqual(
    selectNewLiveSegments(normalPoll, cursor).map((s) => s.sequence),
    [45251, 45252],
  );
});

test('Live HLS cursor advances on servers with fixed MEDIA-SEQUENCE:0 and confirms true encoder resets', () => {
  const zeroSeqCursor = createLiveTrackCursor();
  const pollA = [
    { uri: 'https://cdn.example.com/chunk_100.ts', sequence: 0 },
    { uri: 'https://cdn.example.com/chunk_101.ts', sequence: 1 },
    { uri: 'https://cdn.example.com/chunk_102.ts', sequence: 2 },
  ];
  assert.deepEqual(
    seedInitialLiveWindow(pollA, 1, zeroSeqCursor).map((s) => s.uri),
    ['https://cdn.example.com/chunk_101.ts', 'https://cdn.example.com/chunk_102.ts'],
  );
  const pollB = [
    { uri: 'https://cdn.example.com/chunk_101.ts', sequence: 0 },
    { uri: 'https://cdn.example.com/chunk_102.ts', sequence: 1 },
    { uri: 'https://cdn.example.com/chunk_103.ts', sequence: 2 },
  ];
  assert.deepEqual(
    selectNewLiveSegments(pollB, zeroSeqCursor).map((s) => s.uri),
    ['https://cdn.example.com/chunk_103.ts'],
  );

  // Encoder restart drops sequence from 5000 to 1 -> requires 2 confirming polls
  const resetCursor = createLiveTrackCursor();
  seedInitialLiveWindow(
    [
      { uri: 'https://cdn.example.com/s4999.ts', sequence: 4999 },
      { uri: 'https://cdn.example.com/s5000.ts', sequence: 5000 },
    ],
    0,
    resetCursor,
  );
  const resetManifest1 = [
    { uri: 'https://cdn.example.com/new1.ts', sequence: 1 },
    { uri: 'https://cdn.example.com/new2.ts', sequence: 2 },
  ];
  assert.deepEqual(selectNewLiveSegments(resetManifest1, resetCursor), []);
  const resetManifest2 = [
    { uri: 'https://cdn.example.com/new2.ts', sequence: 2 },
    { uri: 'https://cdn.example.com/new3.ts', sequence: 3 },
  ];
  assert.deepEqual(
    selectNewLiveSegments(resetManifest2, resetCursor).map((s) => s.sequence),
    [2, 3],
  );
});

test('MSE gap-jump and buffered-ahead helpers recover from micro-gaps and boundary stalls', () => {
  const splitRanges = [
    { start: 80935.4, end: 80947.466 },
    { start: 80947.5, end: 80965.433 },
  ];

  // Sums buffered data ahead across micro-gaps so MSE queue does not flood
  const ahead = computeBufferedAhead(splitRanges, 80947.48);
  assert.ok(ahead > 17 && ahead < 18.5);

  // Before first buffered range
  assert.equal(findGapJumpTarget(splitRanges, 80934.0, 2, false, 0), 80935.45);

  // Inside 34ms MSE micro-gap
  assert.equal(findGapJumpTarget(splitRanges, 80947.48, 2, false, 100), 80947.55);

  // Approaching gap boundary while waiting (readyState = 2)
  assert.equal(findGapJumpTarget(splitRanges, 80947.35, 2, false, 300), 80947.55);

  // Stalled inside a contiguous range with buffered media ahead
  assert.equal(
    findGapJumpTarget([{ start: 10, end: 25 }], 14.0, 2, false, 1600),
    14.15,
  );

  // Healthy playback (readyState = 4, advancing cleanly) must NOT jump
  assert.equal(findGapJumpTarget(splitRanges, 80940.0, 4, false, 0), null);
  // Explicitly paused player must NOT jump
  assert.equal(findGapJumpTarget(splitRanges, 80947.48, 2, true, 2000), null);
  assert.equal(findGapJumpTarget(splitRanges, 80940.0, 2, true, 2000), null);
});

test('WASM Engine reassembles >64 KiB video frames split across multiple PES packets', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const wasmBytes = fs.readFileSync(wasmPath);
  const engine = await HlsWasmEngine.create(wasmBytes);

  const patPayload = new Uint8Array([
    0x00, 0x00, 0xB0, 0x0D, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0x00, 0x01, 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00,
  ]);
  const pmtPayload = new Uint8Array([
    0x00, 0x02, 0xB0, 0x12, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0xE1, 0x00, 0xF0, 0x00,
    0x1B, 0xE1, 0x00, 0xF0, 0x00,
    0x00, 0x00, 0x00, 0x00,
  ]);

  const sps = [0x67, 0x42, 0xE0, 0x1E, 0xDA, 0x02, 0x80, 0xBF, 0xE5, 0x84];
  const pps = [0x68, 0xCE, 0x3C, 0x80];
  // Large IDR slice split across two PES packets with identical PTS (simulating >64 KiB Wowza/FHD PES split)
  const idrPart1 = new Uint8Array(240).fill(0xAA);
  idrPart1[0] = 0x65;
  const idrPart2 = new Uint8Array(120).fill(0xBB); // raw continuation bytes, NO Annex-B start code!

  const pes1 = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0,
    0x00, 0x00,
    0x80, 0x80, 0x05,
    0x21, 0x00, 0x05, 0xBF, 0x21, // PTS = 90000
    0x00, 0x00, 0x00, 0x01, 0x09, 0x10, // AUD
    0x00, 0x00, 0x00, 0x01, ...sps,
    0x00, 0x00, 0x00, 0x01, ...pps,
    0x00, 0x00, 0x00, 0x01, ...idrPart1,
  ]);

  const pes2 = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0,
    0x00, 0x00,
    0x80, 0x80, 0x05,
    0x21, 0x00, 0x05, 0xBF, 0x21, // Same PTS = 90000
    ...idrPart2,
  ]);

  // Next frame (P-slice) with PTS = 93000
  const pSlice = [0x41, 0x9A, 0x22, 0x33, 0x44];
  const pes3 = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0,
    0x00, 0x00,
    0x80, 0x80, 0x05,
    0x21, 0x00, 0x05, 0xD6, 0x91, // PTS = 93000
    0x00, 0x00, 0x00, 0x01, 0x09, 0x30, // AUD
    0x00, 0x00, 0x00, 0x01, ...pSlice,
  ]);

  function packetizePes(pes: Uint8Array, startCc: number): { pkts: Uint8Array[]; nextCc: number } {
    const pkts: Uint8Array[] = [];
    let off = 0;
    let cc = startCc;
    let first = true;
    while (off < pes.length) {
      const chunk = pes.subarray(off, off + 184);
      const pkt = new Uint8Array(188);
      pkt[0] = 0x47;
      pkt[1] = (first ? 0x40 : 0x00) | 0x01;
      pkt[2] = 0x00;
      if (chunk.length < 184) {
        const padLen = 184 - chunk.length;
        pkt[3] = 0x30 | (cc & 0x0F); // adaptation + payload
        pkt[4] = padLen - 1;
        if (padLen > 1) {
          pkt[5] = 0x00;
          pkt.fill(0xFF, 6, 4 + padLen);
        }
        pkt.set(chunk, 4 + padLen);
      } else {
        pkt[3] = 0x10 | (cc & 0x0F);
        pkt.set(chunk, 4);
      }
      pkts.push(pkt);
      off += chunk.length;
      cc = (cc + 1) & 0x0F;
      first = false;
    }
    return { pkts, nextCc: cc };
  }

  const p1 = packetizePes(pes1, 0);
  const p2 = packetizePes(pes2, p1.nextCc);
  const p3 = packetizePes(pes3, p2.nextCc);

  const allPkts = [
    buildTsPacket(0x0000, true, patPayload, 0),
    buildTsPacket(0x1000, true, pmtPayload, 0),
    ...p1.pkts,
    ...p2.pkts,
    ...p3.pkts,
  ];
  const ts = new Uint8Array(allPkts.length * 188);
  allPkts.forEach((pkt, i) => ts.set(pkt, i * 188));

  const res = engine.remuxTsSegment(ts);
  assert.equal(res.hasOutput, true);
  assert.equal(res.stats.keyframeCount, 1);

  const media = res.mediaSegment!;
  const dv = new DataView(media.buffer, media.byteOffset, media.byteLength);
  // Locate trun inside moof -> traf
  let trunOff = -1;
  const moofSize = dv.getUint32(0);
  let p = 8;
  while (p < moofSize) {
    const bsz = dv.getUint32(p);
    const bt = String.fromCharCode(media[p + 4], media[p + 5], media[p + 6], media[p + 7]);
    if (bt === 'traf') {
      let q = p + 8;
      while (q < p + bsz) {
        const csz = dv.getUint32(q);
        const ct = String.fromCharCode(media[q + 4], media[q + 5], media[q + 6], media[q + 7]);
        if (ct === 'trun') trunOff = q;
        q += csz;
      }
    }
    p += bsz;
  }
  assert.ok(trunOff > 0);
  const sampleCount = dv.getUint32(trunOff + 12);
  assert.equal(sampleCount, 2, 'Two Access Units (recombined IDR + P) expected');
  const firstSampleSize = dv.getUint32(trunOff + 20 + 4);
  const expectedIdrSampleSize = 4 + idrPart1.length + idrPart2.length;
  assert.equal(firstSampleSize, expectedIdrSampleSize, 'Reassembled IDR sample must retain all continuation bytes');
});

function encodePtsOrDtsBytes(ts33: bigint, markerTopNibble: number): number[] {
  const v = ts33 & ((1n << 33n) - 1n);
  const b0 = ((markerTopNibble & 0x0F) << 4) | (Number((v >> 30n) & 0x07n) << 1) | 0x01;
  const b1 = Number((v >> 22n) & 0xFFn);
  const b2 = (Number((v >> 15n) & 0x7Fn) << 1) | 0x01;
  const b3 = Number((v >> 7n) & 0xFFn);
  const b4 = (Number(v & 0x7Fn) << 1) | 0x01;
  return [b0, b1, b2, b3, b4];
}

function mpeg2Crc32Js(bytes: Uint8Array): number {
  let crc = 0xFFFFFFFF;
  for (let i = 0; i < bytes.length; i++) {
    crc ^= bytes[i] << 24;
    for (let b = 0; b < 8; b++) {
      crc = (crc & 0x80000000) !== 0 ? ((crc << 1) ^ 0x04C11DB7) >>> 0 : (crc << 1) >>> 0;
    }
  }
  return crc >>> 0;
}

function readTfdt64(media: Uint8Array): bigint {
  const dv = new DataView(media.buffer, media.byteOffset, media.byteLength);
  const moofSize = dv.getUint32(0);
  let p = 8;
  while (p < moofSize) {
    const bsz = dv.getUint32(p);
    const bt = String.fromCharCode(media[p + 4], media[p + 5], media[p + 6], media[p + 7]);
    if (bt === 'traf') {
      let q = p + 8;
      while (q < p + bsz) {
        const csz = dv.getUint32(q);
        const ct = String.fromCharCode(media[q + 4], media[q + 5], media[q + 6], media[q + 7]);
        if (ct === 'tfdt') {
          return dv.getBigUint64(q + 12, false);
        }
        q += csz;
      }
    }
    p += bsz;
  }
  throw new Error('tfdt box not found');
}

function findFirstTrun(media: Uint8Array): { off: number; version: number; flags: number; count: number } {
  const dv = new DataView(media.buffer, media.byteOffset, media.byteLength);
  const moofSize = dv.getUint32(0);
  let p = 8;
  while (p < moofSize) {
    const bsz = dv.getUint32(p);
    const bt = String.fromCharCode(media[p + 4], media[p + 5], media[p + 6], media[p + 7]);
    if (bt === 'traf') {
      let q = p + 8;
      while (q < p + bsz) {
        const csz = dv.getUint32(q);
        const ct = String.fromCharCode(media[q + 4], media[q + 5], media[q + 6], media[q + 7]);
        if (ct === 'trun') {
          const vf = dv.getUint32(q + 8, false);
          return {
            off: q,
            version: (vf >>> 24) & 0xFF,
            flags: vf & 0xFFFFFF,
            count: dv.getUint32(q + 12, false),
          };
        }
        q += csz;
      }
    }
    p += bsz;
  }
  throw new Error('trun box not found');
}

test('WASM Engine handles 33-bit PTS/DTS wraparound without timeline reset to zero', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const engine = await HlsWasmEngine.create(fs.readFileSync(wasmPath));

  const patPayload = new Uint8Array([
    0x00, 0x00, 0xB0, 0x0D, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0x00, 0x01, 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00,
  ]);
  const pmtPayload = new Uint8Array([
    0x00, 0x02, 0xB0, 0x12, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0xE1, 0x00, 0xF0, 0x00,
    0x1B, 0xE1, 0x00, 0xF0, 0x00,
    0x00, 0x00, 0x00, 0x00,
  ]);
  const sps = [0x67, 0x42, 0xE0, 0x1E, 0xDA, 0x02, 0x80, 0xBF, 0xE5, 0x84];
  const pps = [0x68, 0xCE, 0x3C, 0x80];
  const idr = [0x65, 0x88, 0x84, 0x21, 0xA0];

  const preWrapPts = (1n << 33n) - 3000n;
  const postWrapPts = 6000n;

  const buildSeg = (pts: bigint, cc: number) => {
    const pes = new Uint8Array([
      0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0x80, 0x05,
      ...encodePtsOrDtsBytes(pts, 2),
      0x00, 0x00, 0x00, 0x01, ...sps,
      0x00, 0x00, 0x00, 0x01, ...pps,
      0x00, 0x00, 0x00, 0x01, ...idr,
    ]);
    const out = new Uint8Array(188 * 3);
    out.set(buildTsPacket(0x0000, true, patPayload, cc), 0);
    out.set(buildTsPacket(0x1000, true, pmtPayload, cc), 188);
    out.set(buildTsPacket(0x0100, true, pes, cc), 376);
    return out;
  };

  const res1 = engine.remuxTsSegment(buildSeg(preWrapPts, 0));
  assert.equal(res1.hasOutput, true);
  assert.equal(readTfdt64(res1.mediaSegment!), preWrapPts);

  const res2 = engine.remuxTsSegment(buildSeg(postWrapPts, 1));
  assert.equal(res2.hasOutput, true);
  assert.equal(readTfdt64(res2.mediaSegment!), (1n << 33n) + postWrapPts);
});

test('WASM Engine writes trun v1 signed CTS for B-frames and prevents clamped-DTS timeline drift', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const engine = await HlsWasmEngine.create(fs.readFileSync(wasmPath));

  const patPayload = new Uint8Array([
    0x00, 0x00, 0xB0, 0x0D, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0x00, 0x01, 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00,
  ]);
  const pmtPayload = new Uint8Array([
    0x00, 0x02, 0xB0, 0x12, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0xE1, 0x00, 0xF0, 0x00,
    0x1B, 0xE1, 0x00, 0xF0, 0x00,
    0x00, 0x00, 0x00, 0x00,
  ]);
  const sps = [0x67, 0x42, 0xE0, 0x1E, 0xDA, 0x02, 0x80, 0xBF, 0xE5, 0x84];
  const pps = [0x68, 0xCE, 0x3C, 0x80];
  const idr = [0x65, 0x88, 0x84, 0x21, 0xA0];
  const pSlice = [0x41, 0x9A, 0x22, 0x33, 0x44];

  // Frame 0: DTS=90000, PTS=96000; Frame 1: DTS=93000, PTS=90000 (CTS=-3000); Frame 2: DTS=93000 (clamped!), PTS=99000
  const pes0 = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0xC0, 0x0A,
    ...encodePtsOrDtsBytes(96000n, 3),
    ...encodePtsOrDtsBytes(90000n, 1),
    0x00, 0x00, 0x00, 0x01, ...sps,
    0x00, 0x00, 0x00, 0x01, ...pps,
    0x00, 0x00, 0x00, 0x01, ...idr,
  ]);
  const pes1 = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0xC0, 0x0A,
    ...encodePtsOrDtsBytes(90000n, 3),
    ...encodePtsOrDtsBytes(93000n, 1),
    0x00, 0x00, 0x00, 0x01, ...pSlice,
  ]);
  const pes2 = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0xC0, 0x0A,
    ...encodePtsOrDtsBytes(99000n, 3),
    ...encodePtsOrDtsBytes(93000n, 1),
    0x00, 0x00, 0x00, 0x01, ...pSlice,
  ]);

  const ts = new Uint8Array(188 * 5);
  ts.set(buildTsPacket(0x0000, true, patPayload, 0), 0);
  ts.set(buildTsPacket(0x1000, true, pmtPayload, 0), 188);
  ts.set(buildTsPacket(0x0100, true, pes0, 0), 376);
  ts.set(buildTsPacket(0x0100, true, pes1, 1), 564);
  ts.set(buildTsPacket(0x0100, true, pes2, 2), 752);

  const res = engine.remuxTsSegment(ts);
  assert.equal(res.hasOutput, true);
  const media = res.mediaSegment!;
  const trun = findFirstTrun(media);
  assert.equal(trun.version, 1);
  assert.equal(trun.flags, 0x000F01);
  assert.equal(trun.count, 3);

  const dv = new DataView(media.buffer, media.byteOffset, media.byteLength);
  // Entry layout: dur(4), size(4), flags(4), cts(4) starting at trun.off + 20
  const cts0 = dv.getInt32(trun.off + 20 + 12, false);
  const cts1 = dv.getInt32(trun.off + 20 + 16 + 12, false);
  const dur2 = dv.getUint32(trun.off + 20 + 32, false);
  const cts2 = dv.getInt32(trun.off + 20 + 32 + 12, false);
  assert.equal(cts0, 6000);
  assert.equal(cts1, -3000);
  assert.equal(dur2, 3000);
  assert.equal(cts2, 3000); // 99000 - (90000 + 3000 + 3000) = +3000, zero drift!
});

test('WASM Engine enforces Continuity Counter duplicate/loss checks and MPEG-2 PAT/PMT CRC32', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const engine = await HlsWasmEngine.create(fs.readFileSync(wasmPath));

  // Build valid MPEG-2 CRC32 PAT
  const patBody = new Uint8Array([
    0x00, 0xB0, 0x0D, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0x00, 0x01, 0xF0, 0x00,
  ]);
  const patCrc = mpeg2Crc32Js(patBody);
  const badPatPayload = new Uint8Array(1 + patBody.length + 4);
  badPatPayload[0] = 0x00;
  badPatPayload.set(patBody, 1);
  new DataView(badPatPayload.buffer).setUint32(1 + patBody.length, (patCrc ^ 0x12345678) >>> 0, false);

  const validPatPayload = new Uint8Array(1 + patBody.length + 4);
  validPatPayload[0] = 0x00;
  validPatPayload.set(patBody, 1);
  new DataView(validPatPayload.buffer).setUint32(1 + patBody.length, patCrc, false);

  const pmtPayload = new Uint8Array([
    0x00, 0x02, 0xB0, 0x12, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0xE1, 0x00, 0xF0, 0x00,
    0x1B, 0xE1, 0x00, 0xF0, 0x00,
    0x00, 0x00, 0x00, 0x00,
  ]);
  const sps = [0x67, 0x42, 0xE0, 0x1E, 0xDA, 0x02, 0x80, 0xBF, 0xE5, 0x84];
  const pps = [0x68, 0xCE, 0x3C, 0x80];
  const idr = [0x65, 0x88, 0x84, 0x21, 0xA0];
  const videoPes = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0x80, 0x05,
    ...encodePtsOrDtsBytes(90000n, 2),
    0x00, 0x00, 0x00, 0x01, ...sps,
    0x00, 0x00, 0x00, 0x01, ...pps,
    0x00, 0x00, 0x00, 0x01, ...idr,
  ]);

  // Corrupted non-zero PAT CRC32 must be rejected
  const badTs = new Uint8Array(188 * 3);
  badTs.set(buildTsPacket(0x0000, true, badPatPayload, 0), 0);
  badTs.set(buildTsPacket(0x1000, true, pmtPayload, 0), 188);
  badTs.set(buildTsPacket(0x0100, true, videoPes, 0), 376);
  const badRes = engine.remuxTsSegment(badTs);
  assert.equal(badRes.hasOutput, false);
  assert.equal(badRes.stats.videoPid, -1);

  const videoPes2 = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0x80, 0x05,
    ...encodePtsOrDtsBytes(93000n, 2),
    0x00, 0x00, 0x00, 0x01, ...idr,
  ]);

  // Valid MPEG-2 PAT CRC + duplicate video CC packet + CC gap packet
  engine.reset();
  const pktV0 = buildTsPacket(0x0100, true, videoPes, 0);
  const pktV0Dup = buildTsPacket(0x0100, true, videoPes, 0);
  const pktV2Gap = buildTsPacket(0x0100, true, videoPes2, 2);
  const ccTs = new Uint8Array(188 * 5);
  ccTs.set(buildTsPacket(0x0000, true, validPatPayload, 0), 0);
  ccTs.set(buildTsPacket(0x1000, true, pmtPayload, 0), 188);
  ccTs.set(pktV0, 376);
  ccTs.set(pktV0Dup, 564); // duplicate CC=0 must be ignored
  ccTs.set(pktV2Gap, 752); // jump 0 -> 2 flags TS packet loss
  const ccRes = engine.remuxTsSegment(ccTs);
  assert.equal(ccRes.hasOutput, true);
  assert.ok((ccRes.stats.errorFlags & WasmErrorFlag.TsPacketLoss) !== 0);
  assert.equal(ccRes.stats.keyframeCount, 2, 'Duplicate CC packet must be discarded (2 keyframes, not 3)');
  const dvCc = new DataView(ccRes.mediaSegment!.buffer, ccRes.mediaSegment!.byteOffset, ccRes.mediaSegment!.byteLength);
  const trunCc = findFirstTrun(ccRes.mediaSegment!);
  const firstSampleSz = dvCc.getUint32(trunCc.off + 20 + 4, false);
  const singlePacketIdrBytes = 4 + (184 - (videoPes.length - idr.length));
  assert.equal(firstSampleSz, singlePacketIdrBytes, 'Duplicate CC packet bytes must not be concatenated into first sample');
});

test('WASM Engine keeps zero-drift 44.1 kHz audio clock and carries split ADTS frames across segments', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const engine = await HlsWasmEngine.create(fs.readFileSync(wasmPath));

  // ADTS AAC-LC 44.1 kHz (freqIdx=4 -> byte2=0x50) Stereo (2ch), frameLen=12 bytes
  const adts44k = new Uint8Array([
    0xFF, 0xF1, 0x50, 0x80, 0x01, 0x9F, 0xFC,
    0x21, 0x10, 0x04, 0x60, 0x8C,
  ]);

  // Segment 1: 3 complete frames + first 5 bytes of a 4th split frame
  const seg1 = new Uint8Array(adts44k.length * 3 + 5);
  seg1.set(adts44k, 0);
  seg1.set(adts44k, 12);
  seg1.set(adts44k, 24);
  seg1.set(adts44k.subarray(0, 5), 36);

  // Segment 2: remaining 7 bytes of split frame + 2 complete frames
  const seg2 = new Uint8Array(7 + adts44k.length * 2);
  seg2.set(adts44k.subarray(5), 0);
  seg2.set(adts44k, 7);
  seg2.set(adts44k, 19);

  const res1 = engine.remuxAacSegment(seg1);
  assert.equal(res1.hasOutput, true);
  assert.equal(res1.stats.sampleRate, 44100);
  assert.equal(findFirstTrun(res1.mediaSegment!).count, 3);
  assert.equal(readTfdt64(res1.mediaSegment!), 0n);

  const res2 = engine.remuxAacSegment(seg2);
  assert.equal(res2.hasOutput, true);
  assert.equal(findFirstTrun(res2.mediaSegment!).count, 3, 'Carried split ADTS frame must combine with 2 full frames');
  assert.equal(readTfdt64(res2.mediaSegment!), 3072n, 'Exact 3 * 1024 sample clock with zero integer-division drift');
});

test('WASM Engine reports ERR_INPUT_TOO_LARGE, isolates spectrum buffer, and decodes unsync ID3v2.4 PRIV strictly', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const engine = await HlsWasmEngine.create(fs.readFileSync(wasmPath));

  // Oversized input (> 16 MiB) reports InputTooLarge flag cleanly
  const oversized = new Uint8Array(16 * 1024 * 1024 + 64);
  const overflowRes = engine.remuxTsSegment(oversized);
  assert.equal(overflowRes.hasOutput, false);
  assert.ok((overflowRes.stats.errorFlags & WasmErrorFlag.InputTooLarge) !== 0);
  assert.ok(overflowRes.stats.warnings.length > 0);

  // Spectrum computation uses isolated SPECTRUM_IN_PTR without corrupting TS_INPUT_PTR
  const tsBytes = buildSyntheticMpegTsSegment();
  const expectedCrc = engine.crc32(tsBytes);
  engine.computeSpectrumBars(new Uint8Array(64).fill(200), 16);
  assert.equal(engine.crc32(tsBytes), expectedCrc);

  // Unsynchronised ID3v2.4 PRIV: fake owner ignored, real Apple owner with 0xFF 0x00 decoded
  engine.reset();
  const fakeOwner = Buffer.from('com.other.streaming.fakeStreamTimestamp\0\0\0\0\0\0', 'ascii');
  assert.equal(fakeOwner.length, 45);
  const fakePriv = new Uint8Array(10 + 45 + 8);
  fakePriv.set(Buffer.from('PRIV', 'ascii'), 0);
  fakePriv[7] = 53;
  fakePriv.set(fakeOwner, 10);
  new DataView(fakePriv.buffer).setBigUint64(55, 180000n, false);

  const realOwner = Buffer.from('com.apple.streaming.transportStreamTimestamp\0', 'ascii');
  // Timestamp = 0x00000000_00FF0090n -> after unsync contains 0xFF 0x00 byte sequence -> encoded as 0xFF 0x00 0x00 0x90
  const unsyncPrivBody = new Uint8Array([
    ...realOwner,
    0x00, 0x00, 0x00, 0x00, 0x00, 0xFF, 0x00, 0x00, 0x90,
  ]);
  const realPriv = new Uint8Array(10 + unsyncPrivBody.length);
  realPriv.set(Buffer.from('PRIV', 'ascii'), 0);
  realPriv[7] = unsyncPrivBody.length;
  realPriv[9] = 0x02; // frame unsync flag
  realPriv.set(unsyncPrivBody, 10);

  const adtsFrame = new Uint8Array([
    0xFF, 0xF1, 0x4C, 0x80, 0x01, 0x9F, 0xFC,
    0x21, 0x10, 0x04, 0x60, 0x8C,
  ]);
  const id3Size = fakePriv.length + realPriv.length;
  const seg = new Uint8Array(10 + id3Size + adtsFrame.length);
  seg[0] = 0x49; seg[1] = 0x44; seg[2] = 0x33; seg[3] = 0x04;
  seg[8] = (id3Size >> 7) & 0x7F;
  seg[9] = id3Size & 0x7F;
  seg.set(fakePriv, 10);
  seg.set(realPriv, 10 + fakePriv.length);
  seg.set(adtsFrame, 10 + id3Size);

  const id3Res = engine.remuxAacSegment(seg);
  assert.equal(id3Res.hasOutput, true);
  // 0x00FF0090 (16711824) / 90 = 185686.9333 ms
  assert.equal(Math.round(id3Res.stats.firstPtsMs), Math.round(0x00FF0090 / 90));
});

test('WASM Engine splits Access Units across unaligned PES packets and split Annex-B start codes', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const engine = await HlsWasmEngine.create(fs.readFileSync(wasmPath));

  const buildExactTsPacket = (pid: number, pusi: boolean, payload: Uint8Array, continuity: number): Uint8Array => {
    const pkt = new Uint8Array(188);
    pkt[0] = 0x47;
    pkt[1] = ((pusi ? 0x40 : 0x00) | ((pid >> 8) & 0x1F)) & 0xFF;
    pkt[2] = pid & 0xFF;
    const pad = 184 - payload.length;
    if (pad <= 0) {
      pkt[3] = 0x10 | (continuity & 0x0F);
      pkt.set(payload.subarray(0, 184), 4);
    } else if (pad === 1) {
      pkt[3] = 0x30 | (continuity & 0x0F);
      pkt[4] = 0; // 1 byte adaptation_field_length = 0
      pkt.set(payload, 5);
    } else {
      pkt[3] = 0x30 | (continuity & 0x0F);
      pkt[4] = pad - 1;
      pkt[5] = 0x00;
      pkt.fill(0xFF, 6, 4 + pad);
      pkt.set(payload, 4 + pad);
    }
    return pkt;
  };

  const patPayload = new Uint8Array([
    0x00, 0x00, 0xB0, 0x0D, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0x00, 0x01, 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00,
  ]);
  const pmtPayload = new Uint8Array([
    0x00, 0x02, 0xB0, 0x12, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0xE1, 0x00, 0xF0, 0x00,
    0x1B, 0xE1, 0x00, 0xF0, 0x00,
    0x00, 0x00, 0x00, 0x00,
  ]);

  const sps = [0x67, 0x42, 0xE0, 0x1E, 0xDA, 0x02, 0x80, 0xBF, 0xE5, 0x84];
  const pps = [0x68, 0xCE, 0x3C, 0x80];
  const aud = [0x00, 0x00, 0x00, 0x01, 0x09, 0xF0];
  const idrHead = [0x65, 0x88, 0x84, 0x21, 0xA0]; // 5 bytes
  const idrTail = [0xAA, 0xBB, 0xCC]; // 3 bytes spilled into PES 1
  const slice1Head = [0x41, 0x9A, 0x22, 0x33, 0x44, 0x55]; // 6 bytes
  const slice1Tail = [0xDD, 0xEE]; // 2 bytes spilled into PES 2
  const slice2 = [0x41, 0x9E, 0x77, 0x88, 0x99]; // 5 bytes

  // PES 0 (pts=90000): AUD + SPS + PPS + IDR head (leaves tail for PES 1)
  const pes0 = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0x80, 0x05,
    ...encodePtsOrDtsBytes(90000n, 2),
    ...aud,
    0x00, 0x00, 0x00, 0x01, ...sps,
    0x00, 0x00, 0x00, 0x01, ...pps,
    0x00, 0x00, 0x00, 0x01, ...idrHead,
  ]);

  // PES 1 (pts=93000) split across two TS packets:
  // TS pkt 1a (pusi=true): PES header + IDR tail + first 2 zero bytes of Frame 1 AUD start code (0x00, 0x00)
  const pes1a = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0x80, 0x05,
    ...encodePtsOrDtsBytes(93000n, 2),
    ...idrTail,
    0x00, 0x00,
  ]);
  // TS pkt 1b (pusi=false): remaining (0x00, 0x01, 0x09, 0xF0) + Slice 1 head
  const pes1b = new Uint8Array([
    0x00, 0x01, 0x09, 0xF0,
    0x00, 0x00, 0x00, 0x01, ...slice1Head,
  ]);

  // PES 2 (pts=96000): Slice 1 tail + Frame 2 AUD + Slice 2
  const pes2 = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0x80, 0x05,
    ...encodePtsOrDtsBytes(96000n, 2),
    ...slice1Tail,
    ...aud,
    0x00, 0x00, 0x00, 0x01, ...slice2,
  ]);

  const ts = new Uint8Array(188 * 6);
  ts.set(buildExactTsPacket(0x0000, true, patPayload, 0), 0);
  ts.set(buildExactTsPacket(0x1000, true, pmtPayload, 0), 188);
  ts.set(buildExactTsPacket(0x0100, true, pes0, 0), 376);
  ts.set(buildExactTsPacket(0x0100, true, pes1a, 1), 564);
  ts.set(buildExactTsPacket(0x0100, false, pes1b, 2), 752);
  ts.set(buildExactTsPacket(0x0100, true, pes2, 3), 940);

  const res = engine.remuxTsSegment(ts);
  assert.equal(res.hasOutput, true);
  assert.equal(res.stats.errorFlags, 0);
  assert.equal(readTfdt64(res.mediaSegment!), 90000n);

  const media = res.mediaSegment!;
  const trun = findFirstTrun(media);
  assert.equal(trun.count, 3);

  const dv = new DataView(media.buffer, media.byteOffset, media.byteLength);
  const sz0 = dv.getUint32(trun.off + 20 + 4, false);
  const sz1 = dv.getUint32(trun.off + 20 + 16 + 4, false);
  const sz2 = dv.getUint32(trun.off + 20 + 32 + 4, false);
  const dur0 = dv.getUint32(trun.off + 20, false);
  const dur1 = dv.getUint32(trun.off + 20 + 16, false);

  assert.equal(dur0, 3000);
  assert.equal(dur1, 3000);
  assert.equal(sz0, 4 + idrHead.length + idrTail.length);
  assert.equal(sz1, 4 + slice1Head.length + slice1Tail.length);
  assert.equal(sz2, 4 + slice2.length);
});

test('WASM Engine SIMD Annex-B scanner & zero-copy Arena API match standard remux output', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const wasmBytes = fs.readFileSync(wasmPath);
  const engineCopy = await HlsWasmEngine.create(wasmBytes);
  const engineZero = await HlsWasmEngine.create(wasmBytes);

  const patPayload = new Uint8Array([
    0x00, 0x00, 0xB0, 0x0D, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0x00, 0x01, 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00,
  ]);
  const pmtPayload = new Uint8Array([
    0x00, 0x02, 0xB0, 0x12, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0xE1, 0x00, 0xF0, 0x00,
    0x1B, 0xE1, 0x00, 0xF0, 0x00,
    0x00, 0x00, 0x00, 0x00,
  ]);

  const sps = [0x67, 0x42, 0xE0, 0x1E, 0xDA, 0x02, 0x80, 0xBF, 0xE5, 0x84];
  const pps = [0x68, 0xCE, 0x3C, 0x80];
  // Large IDR (>2048 bytes, no stray 0x00 bytes except at specific offsets) to exercise 32B v128 SIMD path
  const largeIdr = new Uint8Array(2400);
  largeIdr.fill(0x5A);
  largeIdr[0] = 0x65;
  largeIdr[73] = 0x00;
  largeIdr[74] = 0x00; // two zeros (NOT a start code!)
  largeIdr[75] = 0x02;
  largeIdr[999] = 0x00; // isolated zero inside SIMD lane

  const largePSlice = new Uint8Array(900);
  largePSlice.fill(0x7B);
  largePSlice[0] = 0x41;
  largePSlice[511] = 0x00;

  const pes0 = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0x80, 0x05,
    ...encodePtsOrDtsBytes(90000n, 2),
    0x00, 0x00, 0x00, 0x01, 0x09, 0x10,
    0x00, 0x00, 0x00, 0x01, ...sps,
    0x00, 0x00, 0x00, 0x01, ...pps,
    0x00, 0x00, 0x00, 0x01, ...largeIdr,
  ]);
  const pes1 = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0x80, 0x05,
    ...encodePtsOrDtsBytes(93000n, 2),
    0x00, 0x00, 0x00, 0x01, 0x09, 0x30,
    0x00, 0x00, 0x00, 0x01, ...largePSlice,
  ]);

  const packetize = (pes: Uint8Array, startCc: number) => {
    const pkts: Uint8Array[] = [];
    let off = 0;
    let cc = startCc;
    let first = true;
    while (off < pes.length) {
      const chunk = pes.subarray(off, off + 184);
      const pkt = new Uint8Array(188);
      pkt[0] = 0x47;
      pkt[1] = (first ? 0x40 : 0x00) | 0x01;
      pkt[2] = 0x00;
      if (chunk.length < 184) {
        const pad = 184 - chunk.length;
        pkt[3] = 0x30 | (cc & 0x0F);
        pkt[4] = pad - 1;
        if (pad > 1) {
          pkt[5] = 0x00;
          pkt.fill(0xFF, 6, 4 + pad);
        }
        pkt.set(chunk, 4 + pad);
      } else {
        pkt[3] = 0x10 | (cc & 0x0F);
        pkt.set(chunk, 4);
      }
      pkts.push(pkt);
      off += chunk.length;
      cc = (cc + 1) & 0x0F;
      first = false;
    }
    return { pkts, nextCc: cc };
  };

  const p0 = packetize(pes0, 0);
  const p1 = packetize(pes1, p0.nextCc);
  const allPkts = [
    buildTsPacket(0x0000, true, patPayload, 0),
    buildTsPacket(0x1000, true, pmtPayload, 0),
    ...p0.pkts,
    ...p1.pkts,
  ];
  const ts = new Uint8Array(allPkts.length * 188);
  allPkts.forEach((pkt, idx) => ts.set(pkt, idx * 188));

  const copyRes = engineCopy.remuxTsSegment(ts);
  assert.equal(copyRes.hasOutput, true);
  assert.equal(copyRes.stats.keyframeCount, 1);

  const arenaView = engineZero.getInputBufferView(ts.byteLength);
  assert.equal(arenaView.byteLength, ts.byteLength);
  arenaView.set(ts);
  const zeroRes = engineZero.remuxTsFromArena(ts.byteLength, true);

  assert.equal(zeroRes.hasOutput, true);
  assert.equal(zeroRes.stats.keyframeCount, 1);
  assert.equal(zeroRes.initSegment!.buffer, engineZero.getInputBufferView(0).buffer);
  assert.equal(zeroRes.mediaSegment!.buffer, engineZero.getInputBufferView(0).buffer);
  assert.deepEqual(Buffer.from(zeroRes.initSegment!), Buffer.from(copyRes.initSegment!));
  assert.deepEqual(Buffer.from(zeroRes.mediaSegment!), Buffer.from(copyRes.mediaSegment!));

  const trun = findFirstTrun(copyRes.mediaSegment!);
  assert.equal(trun.count, 2);
  const dv = new DataView(
    copyRes.mediaSegment!.buffer,
    copyRes.mediaSegment!.byteOffset,
    copyRes.mediaSegment!.byteLength,
  );
  assert.equal(dv.getUint32(trun.off + 20 + 4, false), 4 + largeIdr.length);
  assert.equal(dv.getUint32(trun.off + 20 + 16 + 4, false), 4 + largePSlice.length);
});

test('M3U parser preserves channel names containing commas in #EXTINF', () => {
  const m3u = `#EXTM3U
#EXTINF:-1 tvg-id="cnn.es" group-title="Noticias, Mundo",CNN, Español HD
https://stream.example.com/cnnes/live.m3u8`;

  const parsed = parseM3uPlaylist(m3u);
  assert.equal(parsed.channels.length, 1);
  assert.equal(parsed.channels[0].tvgId, 'cnn.es');
  assert.equal(parsed.channels[0].group, 'Noticias, Mundo');
  assert.equal(parsed.channels[0].name, 'CNN, Español HD');
});

test('selectSupportedSourceBufferCodec rejects unsupported HEVC/AV1/E-AC-3 instead of falling back to H.264/AAC', () => {
  const onlyH264Aac = (mime: string) =>
    !mime.includes('hev1') &&
    !mime.includes('av01') &&
    !mime.includes('ec-3') &&
    !mime.includes('avc1.999999') &&
    (mime.includes('avc1') || mime.includes('mp4a'));

  assert.equal(
    selectSupportedSourceBufferCodec('video', 'video/mp4; codecs="hev1.1.6.L93.B0"', onlyH264Aac),
    null,
  );
  assert.equal(
    selectSupportedSourceBufferCodec('video', 'video/mp4; codecs="av01.0.04M.08,mp4a.40.2"', onlyH264Aac),
    null,
  );
  assert.equal(
    selectSupportedSourceBufferCodec('audio', 'audio/mp4; codecs="ec-3"', onlyH264Aac),
    null,
  );

  assert.equal(
    selectSupportedSourceBufferCodec('video', 'video/mp4; codecs="avc1.999999"', onlyH264Aac),
    'video/mp4; codecs="avc1.640028,mp4a.40.2"',
  );
  assert.equal(
    selectSupportedSourceBufferCodec('video', '', () => false),
    null,
  );
});

test('WASM Engine recovers after VIDEO_PES_SIZE (4 MiB) overflow and decodes subsequent valid IDR frame', async () => {
  const wasmPath = path.resolve(process.cwd(), 'public/wasm/hls-engine.wasm');
  const engine = await HlsWasmEngine.create(fs.readFileSync(wasmPath));

  const patPayload = new Uint8Array([
    0x00, 0x00, 0xB0, 0x0D, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0x00, 0x01, 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00,
  ]);
  const pmtPayload = new Uint8Array([
    0x00, 0x02, 0xB0, 0x12, 0x00, 0x01, 0xC1, 0x00, 0x00,
    0xE1, 0x00, 0xF0, 0x00,
    0x1B, 0xE1, 0x00, 0xF0, 0x00,
    0x00, 0x00, 0x00, 0x00,
  ]);

  // 4.1 MiB of non-start-code garbage (~22,850 packets) to trigger ERR_VIDEO_PES_OVERFLOW
  const garbageBytes = 4 * 1024 * 1024 + 128 * 1024;
  const garbagePktCount = Math.ceil(garbageBytes / 184);

  const sps = [0x67, 0x42, 0xE0, 0x1E, 0xDA, 0x02, 0x80, 0xBF, 0xE5, 0x84];
  const pps = [0x68, 0xCE, 0x3C, 0x80];
  const idr = [0x65, 0x88, 0x84, 0x21, 0xA0];
  const recoveryPes = new Uint8Array([
    0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0x80, 0x05,
    ...encodePtsOrDtsBytes(90000n, 2),
    0x00, 0x00, 0x00, 0x01, 0x09, 0x10,
    0x00, 0x00, 0x00, 0x01, ...sps,
    0x00, 0x00, 0x00, 0x01, ...pps,
    0x00, 0x00, 0x00, 0x01, ...idr,
  ]);

  const totalPkts = 2 + 1 + garbagePktCount + 1;
  const ts = new Uint8Array(totalPkts * 188);
  ts.set(buildTsPacket(0x0000, true, patPayload, 0), 0);
  ts.set(buildTsPacket(0x1000, true, pmtPayload, 0), 188);

  // First video packet opens PES with valid PTS
  const pesStart = new Uint8Array(184).fill(0x5A);
  pesStart.set([0x00, 0x00, 0x01, 0xE0, 0x00, 0x00, 0x80, 0x80, 0x05, ...encodePtsOrDtsBytes(60000n, 2)], 0);
  let cc = 0;
  ts.set(buildTsPacket(0x0100, true, pesStart, cc++ & 0x0F), 376);

  const garbageChunk = new Uint8Array(184).fill(0x5A);
  for (let p = 0; p < garbagePktCount; p++) {
    ts.set(buildTsPacket(0x0100, false, garbageChunk, cc++ & 0x0F), (3 + p) * 188);
  }
  ts.set(buildTsPacket(0x0100, true, recoveryPes, cc++ & 0x0F), (3 + garbagePktCount) * 188);

  const res = engine.remuxTsSegment(ts);
  assert.ok((res.stats.errorFlags & WasmErrorFlag.VideoPesOverflow) !== 0);
  assert.equal(res.hasOutput, true);
  assert.equal(res.stats.keyframeCount, 1);
});





