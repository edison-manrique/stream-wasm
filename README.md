# stream-wasm

**Autor:** Edison Manrique Chocce (`edison.manrique.chocce@gmail.com`)  
**Licencia:** [MIT](./LICENSE)

Librería en TypeScript y WebAssembly (AssemblyScript con `Arena` estático zero-alloc en `memory.data` y SIMD habilitado) para demultiplexar flujos MPEG-TS (`H.264 + AAC`) y AAC ADTS crudos, remuxar segmentos ISO BMFF (`fMP4`) compatibles con Media Source Extensions (`MSE`) y reproducir canales de video y radio stream en vivo sin librerías externas de reproducción.

## Características principales

- **Motor AssemblyScript zero-alloc (`assembly/`)**: Toda la memoria se reserva de forma estática en `memory.data` (sin `heap.alloc` ni `memory.grow`), con tabla CRC32 IEEE precomputada, escáner Annex-B acelerado, extracción de metadatos SPS/PPS y cálculo exacto de marcas temporales AAC/H.264.
- **Wrapper TypeScript (`src/`)**: API limpia (`HlsWasmEngine`, `IntegratedHlsPlayer`, parsers M3U/HLS/XMLTV) con caché de compilación `WebAssembly.Module`, vistas reutilizables sobre el buffer WASM, cambio rápido de resolución y recuperación automática ante cuotas del `SourceBuffer`.
- **Playground web PWA (`playground/`)**: Aplicación web progresiva (PWA instalable con caché offline de la app y del binario WASM) en SolidJS (`100vw × 100vh`) con estilos modulares centralizados en `playground/styles/`, selector compacto de categorías, favoritos persistentes entre listas con reordenamiento por arrastre y exportación/importación M3U/JSON, lista lateral accesible en pantalla completa, autoocultamiento de controles/cursor, ocultamiento permanente de canales sin señal, guía EPG XMLTV opcional y visualizador de espectro para radios.

## Atajos de teclado en el reproductor

- `↑` / `↓` o `RePág` / `AvPág`: Cambiar al canal anterior o siguiente (cuando hay varios canales disponibles).
- `C`: Mostrar u ocultar el menú de canales en pantalla completa.
- `F`: Entrar o salir de pantalla completa.
- `Espacio` / `K`: Pausar o reanudar la reproducción.
- `M`: Silenciar o activar el audio.

## Estructura del proyecto

- `assembly/`: Motor WASM modular zero-alloc (`arena.ts`, `bitstream.ts`, `ts_demux.ts`, `fmp4_mux.ts`, `index.ts`).
- `src/`: API pública TypeScript de la librería `stream-wasm` (`src/index.ts`, `HlsWasmEngine`, `IntegratedHlsPlayer`, parsers M3U/HLS/XMLTV).
- `playground/`: Aplicación web de demostración (`index.html`, componentes SolidJS y todos los estilos en `playground/styles/`).
- `.github/workflows/deploy.yml`: Despliegue automático del playground y binario WASM en GitHub Pages.
- `asconfig.json`: Configuración de compilación AssemblyScript (`simd`, `runtime: "stub"`, memoria estática fija).

## Scripts

- `npm run build:wasm`: Compila `assembly/index.ts` en `public/wasm/hls-engine.wasm`.
- `npm run dev`: Compila el binario WASM e inicia el servidor de desarrollo (y proxy CORS `/api/proxy`) en el puerto `3000`.
- `npm run build`: Compila el módulo WASM y genera el bundle estático de producción en `dist/`.
- `npm run lint`: Ejecuta verificación de tipos con TypeScript (`tsc --noEmit`).
- `npm test`: Ejecuta las pruebas unitarias del motor WASM y parsers.

## Uso básico como librería

```ts
import { IntegratedHlsPlayer, parseM3uPlaylist } from 'stream-wasm';

const video = document.querySelector('video')!;
const player = new IntegratedHlsPlayer(video, {
  onStatus: (status, err) => console.log(status, err),
  onLevels: (levels, activeIndex) => console.log(levels, activeIndex),
  onTelemetry: (telemetry) => console.log(telemetry),
  onLiveState: (isLive, atLiveEdge) => console.log(isLive, atLiveEdge),
});

const playlist = parseM3uPlaylist(m3uText);
await player.load(playlist.channels[0].url, playlist.channels[0].mediaType);
```

## Licencia

Distribuido bajo la licencia [MIT](./LICENSE). © 2026 Edison Manrique Chocce.
