import { parseM3uPlaylist, type Channel, type PlaylistMeta } from 'stream-wasm';

export interface IptvOrgPreset {
  id: string;
  label: string;
  subtitle: string;
  m3uUrl: string;
  kind: 'tv' | 'radio';
}

export const DEFAULT_PE_M3U_URL =
  'https://raw.githubusercontent.com/iptv-org/iptv/master/streams/pe.m3u';

// Ejemplos públicos verificados en https://github.com/iptv-org/iptv/tree/master/streams
export const IPTV_ORG_PRESETS: IptvOrgPreset[] = [
  {
    id: 'iptv_org_pe',
    label: 'Perú (pe.m3u)',
    subtitle: 'iptv-org/streams/pe.m3u',
    m3uUrl: 'https://raw.githubusercontent.com/iptv-org/iptv/master/streams/pe.m3u',
    kind: 'tv',
  },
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
    id: 'iptv_org_cl',
    label: 'Chile (cl.m3u)',
    subtitle: 'iptv-org/streams/cl.m3u',
    m3uUrl: 'https://raw.githubusercontent.com/iptv-org/iptv/master/streams/cl.m3u',
    kind: 'tv',
  },
];

// Respaldo inicial inmediato de pe.m3u mientras se actualiza la lista en vivo desde GitHub
const PE_M3U_BOOTSTRAP = `#EXTM3U
#EXTINF:-1 tvg-id="36TVHuacho.pe@SD",36 TV Huacho (720p)
https://live-evg10.tv360.bitel.com.pe/bitel/36tvSRT/playlist.m3u8
#EXTINF:-1 tvg-id="ABCTeleshow.pe@SD",ABC Teleshow (720p)
https://live-evg10.tv360.bitel.com.pe/bitel/abctv/playlist.m3u8
#EXTINF:-1 tvg-id="ABTelevision.pe@SD",ABTelevision (720p)
https://live-evg8.tv360.bitel.com.pe/bitel/abctelevisionSRT/playlist.m3u8
#EXTINF:-1 tvg-id="AgroTV.pe@SD",Agro TV (720p)
https://live-evg8.tv360.bitel.com.pe/bitel/agroSRT/playlist.m3u8
#EXTINF:-1 tvg-id="AlturaTV.pe@SD",Altura TV (720p)
https://live-evg10.tv360.bitel.com.pe/bitel/urbanatv/playlist.m3u8
#EXTINF:-1 tvg-id="AmazoniaTV.pe@SD",Amazonia TV
https://servilive.com:3199/live/amazoniatvlive.m3u8
#EXTINF:-1 tvg-id="AmazonicaTV.pe@SD",Amazonica TV (720p)
https://live-evg8.tv360.bitel.com.pe/bitel/amazonicatvSRT/playlist.m3u8
#EXTINF:-1 tvg-id="AndesTelevision.pe@SD",Andes Television (720p)
https://live-evg7.tv360.bitel.com.pe/bitel/andestvSRT/playlist.m3u8
#EXTINF:-1 tvg-id="AndinaRTV.pe@SD",Andina RTV (720p)
https://live-evg8.tv360.bitel.com.pe/bitel/andinatvSRT/playlist.m3u8
#EXTINF:-1 tvg-id="AntaresTelevision.pe@SD",Antares Television
https://5949aa132c8fb.streamlock.net:1963/iptvantares/liveantarestv/playlist.m3u8
#EXTINF:-1 tvg-id="ArpegioTV.pe@SD",Arpegio TV (720p)
https://live-evg8.tv360.bitel.com.pe/bitel/arpegioSRT/playlist.m3u8
#EXTINF:-1 tvg-id="AtlantisRadioTV.pe@SD",Atlantis Radio TV (720p)
https://live-evg8.tv360.bitel.com.pe/bitel/atlantisSRT/playlist.m3u8`;

export const DEFAULT_CHANNELS: Channel[] = parseM3uPlaylist(PE_M3U_BOOTSTRAP).channels;

export const DEFAULT_PLAYLIST_META: PlaylistMeta = {
  id: 'iptv_org_pe_default',
  name: 'Perú (pe.m3u)',
  sourceUrl: DEFAULT_PE_M3U_URL,
  channelCount: DEFAULT_CHANNELS.length,
  updatedAt: Date.now(),
  isDefault: true,
};

// Ejemplo M3U mixto siguiendo el formato oficial de iptv-org/iptv/streams + radios solo audio
export const SAMPLE_M3U_SNIPPET = `#EXTM3U
#EXTINF:-1 tvg-id="36TVHuacho.pe@SD" group-title="Perú",36 TV Huacho (720p)
#EXTVLCOPT:http-user-agent=stream-wasm/1.0
https://live-evg10.tv360.bitel.com.pe/bitel/36tvSRT/playlist.m3u8
#EXTINF:-1 tvg-id="RTVE24H.es@SD" group-title="Noticias",24 Horas TVE (1080p)
https://rtvelivestream.akamaized.net/rtvesec/24h/24h_main.m3u8
#EXTINF:-1 tvg-id="stream.radio.groove" radio="true" group-title="Radio",SomaFM Groove Salad (MP3)
https://ice1.somafm.com/groovesalad-128-mp3
#EXTINF:-1 tvg-id="stream.radio.lush" radio="true" group-title="Radio",SomaFM Lush (AAC)
https://ice1.somafm.com/lush-128-aac`;
