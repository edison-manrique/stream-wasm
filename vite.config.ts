import fs from 'fs';
import path from 'path';
import {defineConfig, type Plugin} from 'vite';
import solidPlugin from 'vite-plugin-solid';

function buildManifestJson(basePath: string): string {
  return JSON.stringify(
    {
      id: basePath,
      name: 'stream-wasm',
      short_name: 'stream-wasm',
      description:
        'Reproductor IPTV M3U, señales HLS y radio en vivo con motor WebAssembly zero-alloc.',
      theme_color: '#090a0d',
      background_color: '#090a0d',
      display: 'standalone',
      orientation: 'any',
      scope: basePath,
      start_url: basePath,
      icons: [
        {
          src: 'pwa-192x192.png',
          sizes: '192x192',
          type: 'image/png',
          purpose: 'any',
        },
        {
          src: 'pwa-512x512.png',
          sizes: '512x512',
          type: 'image/png',
          purpose: 'any',
        },
        {
          src: 'pwa-maskable-512x512.png',
          sizes: '512x512',
          type: 'image/png',
          purpose: 'maskable',
        },
      ],
    },
    null,
    2,
  );
}

function streamWasmPwaPlugin(basePath: string): Plugin {
  const manifestContent = buildManifestJson(basePath);
  return {
    name: 'stream-wasm-lightweight-pwa',
    configureServer(server) {
      server.middlewares.use((req, res, next) => {
        const cleanUrl = (req.url || '').split('?')[0];
        if (cleanUrl === '/manifest.webmanifest' || cleanUrl.endsWith('/manifest.webmanifest')) {
          res.setHeader('Content-Type', 'application/manifest+json; charset=utf-8');
          res.end(manifestContent);
          return;
        }
        next();
      });
    },
    generateBundle() {
      this.emitFile({
        type: 'asset',
        fileName: 'manifest.webmanifest',
        source: manifestContent,
      });
    },
  };
}

export default defineConfig(() => {
  const basePath = process.env.VITE_BASE_PATH || '/';
  return {
    base: basePath,
    root: path.resolve(__dirname, 'playground'),
    publicDir: path.resolve(__dirname, 'public'),
    build: {
      outDir: path.resolve(__dirname, 'dist'),
      emptyOutDir: true,
    },
    plugins: [
      solidPlugin(),
      streamWasmPwaPlugin(basePath),
      {
        name: 'copy-unbundled-src-assets',
        apply: 'build',
        closeBundle(error?: Error): void {
          if (error) {
            return;
          }
          const distDir = path.resolve(__dirname, 'dist');
          const srcAssets = path.resolve(__dirname, 'src/assets');
          const distAssets = path.resolve(distDir, 'src/assets');
          if (fs.existsSync(distDir) && fs.existsSync(srcAssets)) {
            fs.cpSync(srcAssets, distAssets, {recursive: true, force: true});
          }
        },
      },
    ],
    css: {
      modules: {
        localsConvention: 'camelCaseOnly' as const,
      },
    },
    resolve: {
      alias: {
        '@': path.resolve(__dirname, '.'),
        'stream-wasm': path.resolve(__dirname, 'src/index.ts'),
      },
    },
    server: {
      allowedHosts: true as const,
      hmr: process.env.DISABLE_HMR !== 'true',
      watch: process.env.DISABLE_HMR === 'true' ? null : {},
    },
  };
});
