# stream-wasm

**Autor:** Edison Manrique Chocce (`edison.manrique.chocce@gmail.com`)  
**Licencia:** [Apache-2.0](./LICENSE)

**stream-wasm** es una librería ligera en **TypeScript + WebAssembly (AssemblyScript con memoria Arena estática zero-alloc y SIMD `v128`)** para reproducir streams HLS/IPTV y audio en vivo directamente en el navegador sobre **Media Source Extensions (`MSE`)**, sin depender de reproductores pesados externos.

Convierte segmentos **MPEG-TS (`H.264 + AAC`)** y **AAC ADTS crudo** a fragmentos **ISO BMFF (`fMP4`)** en una sola pasada sin asignaciones dinámicas en el heap ni presión al Garbage Collector (ideal para 1080p60 fluido), y también reproduce listas **CMAF/fMP4**, **AES-128** y radios directas (Icecast/Shoutcast).

---

## Qué incluye la librería

- **Motor WASM (`assembly/` -> `public/wasm/hls-engine.wasm`):**
  - Arena estática fija (`memory.data`, sin `heap.alloc` ni `memory.grow`).
  - Escáner Annex-B acelerado con **SIMD `v128` (32 bytes/ciclo)** en una sola pasada.
  - Multiplexor fMP4 (`ftyp`/`moov`/`moof`/`mdat`) con `trun` v1 para B-frames y reloj exacto de audio sin deriva.
- **Reproductor y utilidades TypeScript (`src/`):**
  - `IntegratedHlsPlayer`: reproductor completo sobre `<video>` con streaming directo de red al Arena WASM, manejo de pistas de audio separadas (`EXT-X-MEDIA:TYPE=AUDIO`), discontinuidades, saltos de micro-huecos MSE y control manual de calidad.
  - `HlsWasmEngine`: acceso directo de bajo nivel al motor WASM (remux TS/AAC, vistas zero-copy y cálculo de barras de espectro).
  - Parsers ligeros: `parseM3uPlaylist`, `parseHlsManifest`, `parseXmltv`, `getChannelNowNext`, `inspectMp4Init` y utilidades de favoritos.

---

## Instalación (aún no publicado en npm)

Todavía no está publicado en el registro público de npm. Puedes integrarlo fácilmente en tu proyecto desde GitHub o de forma local:

### Opción 1: Instalar directo desde GitHub

```bash
npm install github:edison-manrique/stream-wasm
```

### Opción 2: Clonar y enlazar localmente

```bash
git clone https://github.com/edison-manrique/stream-wasm.git
cd stream-wasm
npm install
npm run build:wasm
```

Luego, en el `package.json` de tu proyecto (o con `npm install ../stream-wasm`):

```json
{
  "dependencies": {
    "stream-wasm": "file:../stream-wasm"
  }
}
```

### Requisito del binario `.wasm`

La librería carga por defecto `/wasm/hls-engine.wasm` desde la raíz pública de tu app:

- Copia `node_modules/stream-wasm/public/wasm/hls-engine.wasm` a `public/wasm/hls-engine.wasm` en tu proyecto (en Vite, Next.js o Astro se sirve automáticamente como `/wasm/hls-engine.wasm`).
- Si usas `HlsWasmEngine` de forma independiente en una ruta distinta, puedes pasar la URL personalizada: `await HlsWasmEngine.create('/ruta/hls-engine.wasm')`.

---

## Uso rápido

### 1. Reproducir un stream HLS o lista M3U en un `<video>`

```ts
import { IntegratedHlsPlayer, parseM3uPlaylist } from 'stream-wasm';

const video = document.querySelector('video')!;

const player = new IntegratedHlsPlayer(video, {
  onStatus: (status, error) => {
    if (status === 'error') console.error(error);
  },
  onLevels: (levels, activeIndex) => {
    console.log('Calidades:', levels, 'Activa:', activeIndex);
  },
  onTelemetry: (info) => {
    console.log(`${info.resolution} · ${info.videoCodec} · ${info.bitrateKbps} kbps`);
  },
  onLiveState: (isLive, atLiveEdge) => {
    console.log({ isLive, atLiveEdge });
  },
});

// Reproducir directamente una URL HLS (.m3u8) o radio (.aac/.mp3)
await player.load('https://ejemplo.com/live/playlist.m3u8', 'tv');

// O cargar desde una lista M3U
const res = await fetch('/lista.m3u');
const playlist = parseM3uPlaylist(await res.text());
await player.load(playlist.channels[0].url, playlist.channels[0].mediaType);

// Al desmontar el componente:
player.destroy();
```

### 2. Usar solo el motor WASM para convertir `.ts` o `.aac` a `fMP4`

```ts
import { HlsWasmEngine } from 'stream-wasm';

const engine = await HlsWasmEngine.create('/wasm/hls-engine.wasm');

const tsBytes = new Uint8Array(await (await fetch('/segmento.ts')).arrayBuffer());
const { hasOutput, initSegment, mediaSegment, codecString } = engine.remuxTsSegment(tsBytes);

if (hasOutput && mediaSegment) {
  // initSegment (ftyp+moov) cuando aparece o cambia configuración,
  // mediaSegment (moof+mdat) listo para SourceBuffer.appendBuffer()
  console.log('Codec MSE:', codecString, 'Bytes fMP4:', mediaSegment.byteLength);
}
```

### 3. Parsear playlists M3U y guía EPG XMLTV

```ts
import { parseM3uPlaylist, parseXmltv, getChannelNowNext } from 'stream-wasm';

const { channels, epgUrl } = parseM3uPlaylist(m3uText);
const programmes = parseXmltv(xmltvText);
const nowNext = getChannelNowNext(programmes, channels[0], Date.now());

console.log(nowNext.current?.title, '->', nowNext.next?.title);
```

---

## Ejecutar el Playground incluido

El repositorio incluye un reproductor IPTV/Radio web completo en `playground/` (SolidJS + PWA + proxy CORS local `/api/proxy`):

```bash
npm install
npm run dev
```

Abre `http://localhost:3000`.

### Atajos de teclado del reproductor

- `↑` / `↓` o `RePág` / `AvPág`: Canal anterior o siguiente.
- `C`: Mostrar u ocultar la lista de canales en pantalla completa.
- `F` o doble clic sobre el video: Entrar o salir de pantalla completa.
- `Espacio` / `K`: Pausar o reanudar.
- `M`: Silenciar o activar el audio.

---

## Estructura y scripts

- `assembly/`: Motor AssemblyScript zero-alloc (`arena.ts`, `bitstream.ts`, `ts_demux.ts`, `fmp4_mux.ts`, `index.ts`).
- `src/`: Código público de la librería (`index.ts`, `lib/hlsWasm.ts`, `lib/hlsPlayer.ts`, `lib/m3uParser.ts`, `lib/mp4Inspect.ts`, `lib/epgParser.ts`, `lib/hlsTimeline.ts`, `lib/favorites.ts`).
- `playground/`: App web de demostración en SolidJS.
- `npm run build:wasm`: Compila el binario WebAssembly en `public/wasm/hls-engine.wasm`.
- `npm run build`: Compila WASM y genera el bundle en `dist/`.
- `npm run lint`: Verifica tipos con `tsc --noEmit`.
- `npm test`: Ejecuta la suite de pruebas unitarias (`28` tests).

---

## Licencia

Distribuido bajo la licencia [Apache-2.0](./LICENSE). © 2026 Edison Manrique Chocce.
