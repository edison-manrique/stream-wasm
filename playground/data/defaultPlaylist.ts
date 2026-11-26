import type { Channel, PlaylistMeta } from 'stream-wasm';

export interface IptvOrgPreset {
  id: string;
  label: string;
  subtitle: string;
  m3uUrl: string;
  kind: 'tv' | 'radio';
}

export const DEFAULT_PLAYLIST_META: PlaylistMeta = {
  id: 'canalux_starter',
  name: 'Selección IPTV & Radio en Vivo',
  channelCount: 10,
  updatedAt: Date.now(),
  isDefault: true,
};

// Ejemplos oficiales basados en https://github.com/iptv-org/iptv/tree/master/streams + radios en vivo
export const IPTV_ORG_PRESETS: IptvOrgPreset[] = [
  {
    id: 'iptv_org_es',
    label: 'España (es.m3u)',
    subtitle: 'iptv-org/streams/es.m3u',
    m3uUrl: 'https://raw.githubusercontent.com/iptv-org/iptv/master/streams/es.m3u',
    kind: 'tv',
  },
  {
    id: 'iptv_org_mx',
    label: 'México (mx.m3u)',
    subtitle: 'iptv-org/streams/mx.m3u',
    m3uUrl: 'https://raw.githubusercontent.com/iptv-org/iptv/master/streams/mx.m3u',
    kind: 'tv',
  },
  {
    id: 'iptv_org_ar',
    label: 'Argentina (ar.m3u)',
    subtitle: 'iptv-org/streams/ar.m3u',
    m3uUrl: 'https://raw.githubusercontent.com/iptv-org/iptv/master/streams/ar.m3u',
    kind: 'tv',
  },
  {
    id: 'iptv_org_co',
    label: 'Colombia (co.m3u)',
    subtitle: 'iptv-org/streams/co.m3u',
    m3uUrl: 'https://raw.githubusercontent.com/iptv-org/iptv/master/streams/co.m3u',
    kind: 'tv',
  },
  {
    id: 'iptv_org_pe',
    label: 'Perú (pe.m3u)',
    subtitle: 'iptv-org/streams/pe.m3u',
    m3uUrl: 'https://raw.githubusercontent.com/iptv-org/iptv/master/streams/pe.m3u',
    kind: 'tv',
  },
  {
    id: 'iptv_org_int',
    label: 'Internacional (int.m3u)',
    subtitle: 'iptv-org/streams/int.m3u',
    m3uUrl: 'https://raw.githubusercontent.com/iptv-org/iptv/master/streams/int.m3u',
    kind: 'tv',
  },
];

export const DEFAULT_CHANNELS: Channel[] = [
  {
    id: 'ch_mux_showcase',
    number: '001',
    name: 'Canalux Cine 4K',
    url: 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8',
    group: 'Cine',
    tvgId: 'canalux.cine.hd',
    tvgName: 'Canalux Cine 4K',
    language: 'es',
    mediaType: 'tv',
    isLive: true,
  },
  {
    id: 'ch_apple_bipbop',
    number: '002',
    name: 'Señal Técnica TS',
    url: 'https://devstreaming-cdn.apple.com/videos/streaming/examples/img_bipbop_adv_example_ts/master.m3u8',
    group: 'Documentales',
    tvgId: 'canalux.tech.ts',
    tvgName: 'Señal Técnica TS',
    language: 'es',
    mediaType: 'tv',
    isLive: true,
  },
  {
    id: 'ch_mux_sintel',
    number: '003',
    name: 'Estudio Animación',
    url: 'https://bitdash-a.akamaihd.net/content/sintel/hls/playlist.m3u8',
    group: 'Cine',
    tvgId: 'canalux.animacion',
    tvgName: 'Estudio Animación',
    language: 'es',
    mediaType: 'tv',
    isLive: true,
  },
  {
    id: 'ch_tears_of_steel',
    number: '004',
    name: 'Sci-Fi Horizonte',
    url: 'https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8',
    group: 'Cine',
    tvgId: 'canalux.scifi',
    tvgName: 'Sci-Fi Horizonte',
    language: 'es',
    mediaType: 'tv',
    isLive: true,
  },
  {
    id: 'ch_apple_fmp4',
    number: '005',
    name: 'Noticias 24H CMAF',
    url: 'https://devstreaming-cdn.apple.com/videos/streaming/examples/img_bipbop_adv_example_fmp4/master.m3u8',
    group: 'Noticias',
    tvgId: 'canalux.noticias.24h',
    tvgName: 'Noticias 24H CMAF',
    language: 'es',
    mediaType: 'tv',
    isLive: true,
  },
  {
    id: 'ch_nasa_live',
    number: '006',
    name: 'Órbita & Espacio',
    url: 'https://ntv1.akamaized.net/hls/live/2014075/NASA-NTV1-HLS/master.m3u8',
    group: 'Documentales',
    tvgId: 'canalux.orbita',
    tvgName: 'Órbita & Espacio',
    language: 'en',
    mediaType: 'tv',
    isLive: true,
  },
  {
    id: 'ch_redbull_tv',
    number: '007',
    name: 'Acción & Deportes',
    url: 'https://rbmn-live.akamaized.net/hls/live/590964/BoRB-At/master.m3u8',
    group: 'Deportes',
    tvgId: 'canalux.deportes',
    tvgName: 'Acción & Deportes',
    language: 'es',
    mediaType: 'tv',
    isLive: true,
  },
  {
    id: 'ch_arte_concert',
    number: '008',
    name: 'Sesiones Sonoras TV',
    url: 'https://test-streams.mux.dev/pts_shift/master.m3u8',
    group: 'Música',
    tvgId: 'canalux.musica',
    tvgName: 'Sesiones Sonoras TV',
    language: 'es',
    mediaType: 'tv',
    isLive: true,
  },
  {
    id: 'radio_groovesalad',
    number: '009',
    name: 'Groove Salad FM',
    url: 'https://ice1.somafm.com/groovesalad-128-mp3',
    group: 'Radio',
    tvgId: 'canalux.radio.groove',
    tvgName: 'Groove Salad FM',
    language: 'en',
    mediaType: 'radio',
    isLive: true,
  },
  {
    id: 'radio_lush',
    number: '010',
    name: 'Radio Lush Nocturna',
    url: 'https://ice1.somafm.com/lush-128-aac',
    group: 'Radio',
    tvgId: 'canalux.radio.lush',
    tvgName: 'Radio Lush Nocturna',
    language: 'en',
    mediaType: 'radio',
    isLive: true,
  },
];

// Ejemplo M3U mixto siguiendo el formato oficial de iptv-org/iptv/streams + radios solo audio
export const SAMPLE_M3U_SNIPPET = `#EXTM3U
#EXTINF:-1 tvg-id="RTVE24H.es@SD" tvg-logo="https://i.imgur.com/1sA1Y1y.png" group-title="Noticias",24 Horas TVE (1080p)
#EXTVLCOPT:http-user-agent=Canalux-IPTV/1.0
https://rtvelivestream.akamaized.net/rtvesec/24h/24h_main.m3u8
#EXTINF:-1 tvg-id="canalux.cine.hd" group-title="Cine",Canalux Cine Showcase (1080p)
https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8
#EXTINF:-1 tvg-id="canalux.radio.groove" radio="true" group-title="Radio",SomaFM Groove Salad (MP3)
https://ice1.somafm.com/groovesalad-128-mp3
#EXTINF:-1 tvg-id="canalux.radio.lush" radio="true" group-title="Radio",SomaFM Lush (AAC)
https://ice1.somafm.com/lush-128-aac`;
