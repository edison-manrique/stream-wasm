# stream-wasm

**Autor:** Edison Manrique Chocce (`edison.manrique.chocce@gmail.com`)

Librería en TypeScript y WebAssembly (AssemblyScript con `Arena` estático zero-alloc en `memory.data`) para demultiplexar flujos MPEG-TS (`H.264 + AAC`) y AAC ADTS crudos, remuxar segmentos ISO BMFF (`fMP4`) compatibles con Media Source Extensions (`MSE`) y reproducir canales de video y radio stream en vivo sin librerías externas de reproducción.

## Estructura del proyecto

- `assembly/`: Motor WASM modular zero-alloc (`arena.ts`, `bitstream.ts`, `ts_demux.ts`, `fmp4_mux.ts`, `index.ts`).
- `src/`: API pública TypeScript de la librería `stream-wasm` (`src/index.ts`, `HlsWasmEngine`, `IntegratedHlsPlayer`, parsers M3U/HLS/XMLTV).
- `playground/`: Aplicación web de demostración (`index.html`, componentes SolidJS y todos los estilos centralizados en `playground/styles/`).
- `.github/workflows/deploy.yml`: Despliegue automático del playground y binario WASM en GitHub Pages.

## Scripts

- `npm run dev`: Compila el binario WASM e inicia el servidor de desarrollo en el puerto `3000`.
- `npm run build`: Compila `public/wasm/hls-engine.wasm` y genera el bundle estático en `dist/`.
- `npm run lint`: Ejecuta verificación de tipos con TypeScript (`tsc --noEmit`).
- `npm test`: Ejecuta las pruebas unitarias del motor WASM y parsers.
