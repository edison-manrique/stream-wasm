import { For, Show, createSignal, type Component } from 'solid-js';
import {
  parseM3uPlaylist,
  parseXmltv,
  toProxiedUrl,
  type Channel,
  type EpgProgramme,
  type PlaylistMeta,
} from 'stream-wasm';
import { IPTV_ORG_PRESETS, SAMPLE_M3U_SNIPPET, type IptvOrgPreset } from '../data/defaultPlaylist';
import { CloseIcon } from './Icons';
import styles from '../styles/PlaylistModal.module.css';

interface PlaylistImportResult {
  name: string;
  channels: Channel[];
  epgProgrammes?: EpgProgramme[];
  sourceUrl?: string;
  epgUrl?: string;
}

interface PlaylistModalProps {
  mode: 'modal' | 'page';
  savedPlaylists: PlaylistMeta[];
  activePlaylistId: string;
  onImport: (result: PlaylistImportResult) => void;
  onSelectSaved: (playlistId: string) => void;
  onDeleteSaved: (playlistId: string) => void;
  onRestoreDefault: () => void;
  onClose?: () => void;
}

export const PlaylistModal: Component<PlaylistModalProps> = (props) => {
  const [tab, setTab] = createSignal<'url' | 'text' | 'file'>('url');
  const [playlistName, setPlaylistName] = createSignal('');
  const [m3uUrl, setM3uUrl] = createSignal('');
  const [epgUrl, setEpgUrl] = createSignal('');
  const [rawM3uText, setRawM3uText] = createSignal('');
  const [fileM3uText, setFileM3uText] = createSignal('');
  const [fileXmlText, setFileXmlText] = createSignal('');
  const [loading, setLoading] = createSignal(false);
  const [errorMsg, setErrorMsg] = createSignal('');

  const fetchTextWithProxyFallback = async (url: string): Promise<string> => {
    try {
      const direct = await fetch(url, { mode: 'cors' });
      if (direct.ok) return await direct.text();
    } catch {
      // Fall back to Express CORS proxy
    }
    const proxied = await fetch(toProxiedUrl(url));
    if (!proxied.ok) {
      throw new Error(`No se pudo descargar desde la URL (HTTP ${proxied.status})`);
    }
    return await proxied.text();
  };

  const handleFileChange = async (e: Event, kind: 'm3u' | 'xml') => {
    const input = e.currentTarget as HTMLInputElement;
    const file = input.files?.[0];
    if (!file) return;
    const text = await file.text();
    if (kind === 'm3u') {
      setFileM3uText(text);
      if (!playlistName()) {
        setPlaylistName(file.name.replace(/\.(m3u8?|txt)$/i, ''));
      }
    } else {
      setFileXmlText(text);
    }
  };

  const handleSubmit = async (e: Event) => {
    e.preventDefault();
    setErrorMsg('');

    let m3uContent = '';
    let resolvedName = playlistName().trim();
    let resolvedSourceUrl: string | undefined;
    let resolvedEpgUrl = epgUrl().trim() || undefined;
    let parsedEpg: EpgProgramme[] | undefined;

    setLoading(true);
    try {
      if (tab() === 'url') {
        const url = m3uUrl().trim();
        if (!url) {
          throw new Error('Introduce la URL de una lista M3U o M3U8.');
        }
        resolvedSourceUrl = url;
        m3uContent = await fetchTextWithProxyFallback(url);
        if (!resolvedName) {
          try {
            resolvedName = new URL(url).hostname;
          } catch {
            resolvedName = 'Lista remota';
          }
        }
      } else if (tab() === 'text') {
        m3uContent = rawM3uText().trim();
        if (!m3uContent) {
          throw new Error('Pega el contenido M3U antes de importar.');
        }
        if (!resolvedName) resolvedName = 'Lista personalizada';
      } else {
        m3uContent = fileM3uText().trim();
        if (!m3uContent) {
          throw new Error('Selecciona un archivo .m3u o .m3u8 válido.');
        }
        if (!resolvedName) resolvedName = 'Archivo M3U local';
      }

      const parsed = parseM3uPlaylist(m3uContent);
      if (parsed.channels.length === 0) {
        throw new Error('No se encontraron canales con URLs válidas en la lista M3U.');
      }

      const finalEpgUrl = resolvedEpgUrl || parsed.epgUrl;
      if (fileXmlText().trim()) {
        parsedEpg = parseXmltv(fileXmlText());
      } else if (finalEpgUrl) {
        try {
          const xmlText = await fetchTextWithProxyFallback(finalEpgUrl);
          const progs = parseXmltv(xmlText);
          if (progs.length > 0) parsedEpg = progs;
        } catch {
          // If remote EPG fails, proceed cleanly with channels and live fallback EPG
        }
      }

      props.onImport({
        name: resolvedName,
        channels: parsed.channels,
        epgProgrammes: parsedEpg,
        sourceUrl: resolvedSourceUrl,
        epgUrl: finalEpgUrl,
      });

      props.onClose?.();
    } catch (err) {
      setErrorMsg(err instanceof Error ? err.message : 'Error al procesar la lista');
    } finally {
      setLoading(false);
    }
  };

  const loadPreset = async (preset: IptvOrgPreset) => {
    setErrorMsg('');
    setPlaylistName(`iptv-org · ${preset.label}`);
    setM3uUrl(preset.m3uUrl);
    setLoading(true);
    try {
      const m3uContent = await fetchTextWithProxyFallback(preset.m3uUrl);
      const parsed = parseM3uPlaylist(m3uContent);
      if (parsed.channels.length === 0) {
        throw new Error('La lista seleccionada no devolvió canales válidos.');
      }

      let parsedEpg: EpgProgramme[] | undefined;
      if (parsed.epgUrl) {
        try {
          const xmlText = await fetchTextWithProxyFallback(parsed.epgUrl);
          const progs = parseXmltv(xmlText);
          if (progs.length > 0) parsedEpg = progs;
        } catch {
          // Sin guía EPG disponible
        }
      }

      props.onImport({
        name: `iptv-org · ${preset.label}`,
        channels: parsed.channels,
        epgProgrammes: parsedEpg,
        sourceUrl: preset.m3uUrl,
        epgUrl: parsed.epgUrl,
      });
      props.onClose?.();
    } catch (err) {
      setErrorMsg(
        err instanceof Error ? err.message : `No se pudo importar ${preset.label}`,
      );
    } finally {
      setLoading(false);
    }
  };

  const panelContent = (
    <div class={styles.panel}>
      <div class={styles.header}>
        <h2 class={styles.title}>Importar lista IPTV y guía EPG</h2>
        <Show when={props.mode === 'modal' && props.onClose}>
          <button
            type="button"
            class={styles.closeBtn}
            onClick={() => props.onClose?.()}
            aria-label="Cerrar ventana"
          >
            <CloseIcon size={18} />
          </button>
        </Show>
      </div>

      <div class={styles.body}>
        <div class={styles.tabs} role="tablist" aria-label="Método de importación">
          <button
            type="button"
            role="tab"
            aria-selected={tab() === 'url'}
            class={`${styles.tabBtn} ${tab() === 'url' ? styles.tabBtnActive : ''}`}
            onClick={() => {
              setTab('url');
              setErrorMsg('');
            }}
          >
            Desde URL
          </button>
          <button
            type="button"
            role="tab"
            aria-selected={tab() === 'text'}
            class={`${styles.tabBtn} ${tab() === 'text' ? styles.tabBtnActive : ''}`}
            onClick={() => {
              setTab('text');
              setErrorMsg('');
            }}
          >
            Pegar texto M3U
          </button>
          <button
            type="button"
            role="tab"
            aria-selected={tab() === 'file'}
            class={`${styles.tabBtn} ${tab() === 'file' ? styles.tabBtnActive : ''}`}
            onClick={() => {
              setTab('file');
              setErrorMsg('');
            }}
          >
            Subir archivo
          </button>
        </div>

        <form onSubmit={handleSubmit} class={styles.fieldGroup}>
          <div class={styles.fieldGroup}>
            <label class={styles.label} for="playlist-name-input">
              Nombre de la lista (opcional)
            </label>
            <input
              id="playlist-name-input"
              type="text"
              class={styles.input}
              placeholder="Ej. TDT España, Deportes HD..."
              value={playlistName()}
              onInput={(e) => setPlaylistName(e.currentTarget.value)}
            />
          </div>

          <Show when={tab() === 'url'}>
            <div class={styles.fieldGroup}>
              <label class={styles.label} for="m3u-url-input">
                URL de lista M3U / M3U8
              </label>
              <input
                id="m3u-url-input"
                type="url"
                class={styles.input}
                placeholder="https://ejemplo.com/lista.m3u"
                value={m3uUrl()}
                onInput={(e) => setM3uUrl(e.currentTarget.value)}
              />
            </div>

            <div class={styles.fieldGroup}>
              <label class={styles.label} for="epg-url-input">
                URL de guía EPG XMLTV (opcional)
              </label>
              <input
                id="epg-url-input"
                type="url"
                class={styles.input}
                placeholder="https://ejemplo.com/epg.xml"
                value={epgUrl()}
                onInput={(e) => setEpgUrl(e.currentTarget.value)}
              />
              <span class={styles.hint}>
                Compatible con listas TV HLS y Radio M3U (MP3, AAC, OGG). Si la lista incluye url-tvg, se detectará automáticamente.
              </span>
            </div>

            <div class={styles.presetsSection}>
              <span class={styles.label}>Ejemplos públicos (iptv-org/streams)</span>
              <div class={styles.presetsGrid} data-testid="iptv-org-presets">
                <For each={IPTV_ORG_PRESETS}>
                  {(preset) => (
                    <button
                      type="button"
                      class={styles.presetBtn}
                      disabled={loading()}
                      onClick={() => void loadPreset(preset)}
                    >
                      <span class={styles.presetTitle}>{preset.label}</span>
                      <span class={styles.presetSub}>{preset.subtitle}</span>
                    </button>
                  )}
                </For>
              </div>
            </div>
          </Show>

          <Show when={tab() === 'text'}>
            <div class={styles.fieldGroup}>
              <label class={styles.label} for="m3u-raw-textarea">
                Contenido M3U / #EXTM3U (TV y Radio)
              </label>
              <textarea
                id="m3u-raw-textarea"
                class={styles.textarea}
                placeholder="#EXTM3U&#10;#EXTINF:-1 group-title=&quot;Cine&quot;,Mi Canal HD&#10;https://...&#10;#EXTINF:-1 radio=&quot;true&quot; group-title=&quot;Radio&quot;,Mi Emisora&#10;https://.../stream.mp3"
                value={rawM3uText()}
                onInput={(e) => setRawM3uText(e.currentTarget.value)}
              />
            </div>
          </Show>

          <Show when={tab() === 'file'}>
            <div class={styles.fileRow} data-testid="file-upload-row">
              <label class={styles.fileInputWrap}>
                <span class={styles.label}>Archivo de canales (.m3u / .m3u8)</span>
                <input
                  type="file"
                  class={styles.fileInput}
                  accept=".m3u,.m3u8,.txt"
                  onChange={(e) => handleFileChange(e, 'm3u')}
                />
              </label>
              <label class={styles.fileInputWrap}>
                <span class={styles.label}>Archivo EPG XMLTV (.xml, opcional)</span>
                <input
                  type="file"
                  class={styles.fileInput}
                  accept=".xml,.xmltv"
                  onChange={(e) => handleFileChange(e, 'xml')}
                />
              </label>
            </div>
          </Show>

          <Show when={errorMsg()}>
            <div class={styles.errorBox} role="alert">
              {errorMsg()}
            </div>
          </Show>

          <div class={styles.actionsRow}>
            <div>
              <Show when={tab() === 'text'}>
                <button
                  type="button"
                  class={styles.secondaryBtn}
                  onClick={() => setRawM3uText(SAMPLE_M3U_SNIPPET)}
                >
                  Cargar ejemplo
                </button>
              </Show>
            </div>

            <div class={styles.actionsRight}>
              <Show when={props.mode === 'modal' && props.onClose}>
                <button
                  type="button"
                  class={styles.secondaryBtn}
                  onClick={() => props.onClose?.()}
                >
                  Cancelar
                </button>
              </Show>
              <button type="submit" class={styles.primaryBtn} disabled={loading()}>
                {loading() ? 'Procesando...' : 'Cargar canales'}
              </button>
            </div>
          </div>
        </form>

        <div class={styles.savedSection}>
          <div class={styles.savedHeader}>
            <h3 class={styles.savedTitle}>Listas guardadas</h3>
            <button
              type="button"
              class={styles.secondaryBtn}
              onClick={() => {
                props.onRestoreDefault();
                props.onClose?.();
              }}
            >
              Restaurar lista inicial
            </button>
          </div>

          <div class={styles.savedList}>
            <For each={props.savedPlaylists}>
              {(pl) => (
                <div class={styles.savedItem}>
                  <div class={styles.savedMeta}>
                    <span class={styles.savedName}>{pl.name}</span>
                    <span class={styles.savedSub}>
                      {pl.channelCount} canales
                      {pl.id === props.activePlaylistId ? ' · Activa' : ''}
                    </span>
                  </div>
                  <div class={styles.actionsRight}>
                    <Show when={pl.id !== props.activePlaylistId}>
                      <button
                        type="button"
                        class={styles.secondaryBtn}
                        onClick={() => {
                          props.onSelectSaved(pl.id);
                          props.onClose?.();
                        }}
                      >
                        Activar
                      </button>
                    </Show>
                    <Show when={!pl.isDefault}>
                      <button
                        type="button"
                        class={styles.secondaryBtn}
                        onClick={() => props.onDeleteSaved(pl.id)}
                      >
                        Eliminar
                      </button>
                    </Show>
                  </div>
                </div>
              )}
            </For>
          </div>
        </div>
      </div>
    </div>
  );

  return (
    <Show
      when={props.mode === 'modal'}
      fallback={<section class={styles.inlinePage}>{panelContent}</section>}
    >
      <div
        class={styles.overlay}
        role="dialog"
        aria-modal="true"
        aria-label="Importar lista IPTV"
      >
        {panelContent}
      </div>
    </Show>
  );
};
