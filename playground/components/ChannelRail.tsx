import { For, Show, createEffect, createSignal, type Component } from 'solid-js';
import { getChannelNowNext, type Channel, type EpgProgramme } from 'stream-wasm';
import {
  CloseIcon,
  DownloadIcon,
  GripVerticalIcon,
  RadioIcon,
  SearchIcon,
  StarIcon,
  UploadIcon,
} from './Icons';
import styles from '../styles/ChannelRail.module.css';

export interface CategoryGroupOption {
  name: string;
  count: number;
}

interface ChannelRailProps {
  visibleTotalCount: number;
  filteredChannels: Channel[];
  categoryGroups: CategoryGroupOption[];
  hasRadios: boolean;
  activeCategory: string;
  searchQuery: string;
  activeChannelId: string;
  favoriteUrls: Set<string>;
  favoriteCount: number;
  hiddenCount: number;
  favoriteNotice?: string;
  programmes: EpgProgramme[];
  hasEpg: boolean;
  nowMs: number;
  isOpenMobile: boolean;
  isFullscreen?: boolean;
  isOpenFullscreen?: boolean;
  onSelectChannel: (channel: Channel) => void;
  onSelectCategory: (cat: string) => void;
  onSearchChange: (q: string) => void;
  onToggleFavorite: (channel: Channel) => void;
  onReorderFavorites: (fromUrl: string, toUrl: string) => void;
  onExportFavorites: () => void;
  onImportFavorites: (rawText: string) => void;
  onCloseFullscreen?: () => void;
}

const ChannelLogo: Component<{ channel: Channel }> = (props) => {
  const [imgError, setImgError] = createSignal(false);

  const initials = () => {
    const words = props.channel.name.trim().split(/\s+/);
    if (words.length >= 2) {
      return `${words[0][0] || ''}${words[1][0] || ''}`.toUpperCase();
    }
    return props.channel.name.slice(0, 2).toUpperCase();
  };

  return (
    <div class={styles.logoBox}>
      <Show
        when={props.channel.logo && !imgError()}
        fallback={
          props.channel.mediaType === 'radio' ? (
            <RadioIcon size={15} class={styles.logoFallback} />
          ) : (
            <span class={styles.logoFallback}>{initials()}</span>
          )
        }
      >
        <img
          src={props.channel.logo}
          alt={props.channel.name}
          class={styles.logoImg}
          referrerPolicy="no-referrer"
          onError={() => setImgError(true)}
        />
      </Show>
    </div>
  );
};

export const ChannelRail: Component<ChannelRailProps> = (props) => {
  let listRef: HTMLDivElement | undefined;
  let favImportInputRef: HTMLInputElement | undefined;

  const [draggedUrl, setDraggedUrl] = createSignal<string | null>(null);
  const [dragOverUrl, setDragOverUrl] = createSignal<string | null>(null);

  const isGroupCategory = () =>
    props.activeCategory !== 'Todos' &&
    props.activeCategory !== 'Favoritos' &&
    props.activeCategory !== 'Radios';

  const canDragFavorites = () =>
    props.activeCategory === 'Favoritos' &&
    props.searchQuery.trim().length === 0 &&
    props.filteredChannels.length > 1;

  createEffect(() => {
    const activeId = props.activeChannelId;
    if (!activeId || !listRef) return;
    const activeEl = listRef.querySelector('[aria-current="true"]') as HTMLElement | null;
    activeEl?.scrollIntoView({ block: 'nearest' });
  });

  const handleImportFile = async (e: Event & { currentTarget: HTMLInputElement }) => {
    const file = e.currentTarget.files?.[0];
    e.currentTarget.value = '';
    if (!file) return;
    const text = await file.text();
    props.onImportFavorites(text);
  };

  return (
    <aside
      class={`${styles.rail} ${props.isOpenMobile ? styles.railOpen : ''} ${
        props.isFullscreen ? styles.railFullscreen : ''
      } ${props.isFullscreen && props.isOpenFullscreen ? styles.railFullscreenOpen : ''}`}
      aria-label="Lista de canales IPTV"
      aria-hidden={props.isFullscreen && !props.isOpenFullscreen ? true : undefined}
      data-testid="channel-rail"
    >
      <div class={styles.controlsHeader}>
        <Show when={props.isFullscreen}>
          <div class={styles.fsHeaderRow}>
            <span class={styles.fsTitle}>Canales</span>
            <button
              type="button"
              class={styles.fsCloseBtn}
              aria-label="Cerrar menú de canales"
              onClick={(e) => {
                e.currentTarget.blur();
                props.onCloseFullscreen?.();
              }}
            >
              <CloseIcon size={15} />
            </button>
          </div>
        </Show>

        <div class={styles.searchWrap}>
          <span class={styles.searchIcon}>
            <SearchIcon size={15} />
          </span>
          <input
            type="search"
            class={styles.searchInput}
            placeholder="Buscar canal, radio o programa..."
            aria-label="Buscar canal"
            value={props.searchQuery}
            onInput={(e) => props.onSearchChange(e.currentTarget.value)}
          />
          <Show when={props.searchQuery.length > 0}>
            <button
              type="button"
              class={styles.clearBtn}
              aria-label="Limpiar búsqueda"
              onClick={() => props.onSearchChange('')}
            >
              <CloseIcon size={14} />
            </button>
          </Show>
        </div>

        <div class={styles.filterRow} data-testid="category-filter-bar">
          <div class={styles.primaryTabs} role="tablist" aria-label="Filtros principales">
            <button
              type="button"
              role="tab"
              aria-selected={props.activeCategory === 'Todos'}
              class={`${styles.catBtn} ${props.activeCategory === 'Todos' ? styles.catBtnActive : ''}`}
              onClick={() => props.onSelectCategory('Todos')}
            >
              Todos
            </button>
            <button
              type="button"
              role="tab"
              aria-selected={props.activeCategory === 'Favoritos'}
              class={`${styles.catBtn} ${props.activeCategory === 'Favoritos' ? styles.catBtnActive : ''}`}
              onClick={() => props.onSelectCategory('Favoritos')}
              data-testid="tab-favoritos"
            >
              Favoritos{props.favoriteCount > 0 ? ` (${props.favoriteCount})` : ''}
            </button>
            <Show when={props.hasRadios}>
              <button
                type="button"
                role="tab"
                aria-selected={props.activeCategory === 'Radios'}
                class={`${styles.catBtn} ${props.activeCategory === 'Radios' ? styles.catBtnActive : ''}`}
                onClick={() => props.onSelectCategory('Radios')}
              >
                Radios
              </button>
            </Show>
          </div>

          <Show when={props.categoryGroups.length > 0 || props.hiddenCount > 0}>
            <select
              class={`${styles.categorySelect} ${isGroupCategory() ? styles.categorySelectActive : ''}`}
              aria-label="Filtrar por categoría"
              data-testid="category-select"
              value={isGroupCategory() ? props.activeCategory : ''}
              onChange={(e) => {
                const val = e.currentTarget.value;
                props.onSelectCategory(val || 'Todos');
              }}
            >
              <option value="">Categorías ({props.categoryGroups.length})</option>
              <For each={props.categoryGroups}>
                {(grp) => (
                  <option value={grp.name}>
                    {grp.name} ({grp.count})
                  </option>
                )}
              </For>
              <option value="Ocultos">Ocultos ({props.hiddenCount})</option>
            </select>
          </Show>
        </div>

        <Show when={props.activeCategory === 'Favoritos'}>
          <div class={styles.favActionsBar} data-testid="favorites-actions">
            <button
              type="button"
              class={styles.favActionBtn}
              disabled={props.favoriteCount === 0}
              onClick={() => props.onExportFavorites()}
              data-testid="export-favorites-btn"
            >
              <DownloadIcon size={13} />
              <span>Exportar M3U</span>
            </button>
            <button
              type="button"
              class={styles.favActionBtn}
              onClick={() => favImportInputRef?.click()}
              data-testid="import-favorites-btn"
            >
              <UploadIcon size={13} />
              <span>Importar</span>
            </button>
            <input
              ref={favImportInputRef}
              type="file"
              accept=".m3u,.m3u8,.json,.txt"
              class={styles.hiddenFileInput}
              onChange={(e) => void handleImportFile(e)}
              data-testid="import-favorites-input"
            />
          </div>
        </Show>

        <div class={styles.railMetaRow}>
          <span class="tabular">
            {props.activeCategory === 'Favoritos'
              ? props.filteredChannels.length === 1
                ? '1 favorito'
                : `${props.filteredChannels.length} favoritos`
              : props.activeCategory === 'Ocultos'
                ? props.filteredChannels.length === 1
                  ? '1 oculto'
                  : `${props.filteredChannels.length} ocultos`
                : `${props.filteredChannels.length} de ${props.visibleTotalCount} canales`}
          </span>
          <Show
            when={props.favoriteNotice}
            fallback={
              <span>
                {canDragFavorites()
                  ? 'Arrastra para reordenar'
                  : props.activeCategory === 'Ocultos'
                    ? 'Pulsa ★ para restaurar'
                    : props.activeCategory}
              </span>
            }
          >
            <span class={styles.metaNotice} data-testid="favorites-notice">
              {props.favoriteNotice}
            </span>
          </Show>
        </div>
      </div>

      <div ref={listRef} class={styles.channelList} data-testid="channel-list">
        <Show
          when={props.filteredChannels.length > 0}
          fallback={
            <div class={styles.emptyState}>
              <span>
                {props.activeCategory === 'Favoritos' && !props.searchQuery.trim()
                  ? 'Aún no tienes canales guardados en favoritos.'
                  : props.activeCategory === 'Ocultos' && !props.searchQuery.trim()
                    ? 'No hay canales ocultos.'
                    : 'No hay canales disponibles para el filtro actual.'}
              </span>
              <Show
                when={
                  (props.activeCategory !== 'Favoritos' && props.activeCategory !== 'Ocultos') ||
                  props.searchQuery.trim().length > 0
                }
              >
                <button
                  type="button"
                  class={styles.emptyResetBtn}
                  onClick={() => {
                    props.onSearchChange('');
                    props.onSelectCategory('Todos');
                  }}
                >
                  Ver todos los canales
                </button>
              </Show>
            </div>
          }
        >
          <For each={props.filteredChannels}>
            {(channel) => {
              const isActive = () => props.activeChannelId === channel.id;
              const isFav = () => props.favoriteUrls.has(channel.url.trim());
              const epg = () =>
                props.hasEpg ? getChannelNowNext(props.programmes, channel, props.nowMs) : null;
              const isDragging = () => draggedUrl() === channel.url;
              const isDropTarget = () =>
                dragOverUrl() === channel.url && draggedUrl() !== channel.url;

              return (
                <div
                  class={`${styles.channelRow} ${isActive() ? styles.channelRowActive : ''} ${
                    isDragging() ? styles.channelRowDragging : ''
                  } ${isDropTarget() ? styles.channelRowDropTarget : ''}`}
                  draggable={canDragFavorites()}
                  data-fav-url={channel.url}
                  onDragStart={(e) => {
                    if (!canDragFavorites()) return;
                    setDraggedUrl(channel.url);
                    if (e.dataTransfer) {
                      e.dataTransfer.effectAllowed = 'move';
                      e.dataTransfer.setData('text/plain', channel.url);
                    }
                  }}
                  onDragOver={(e) => {
                    if (!canDragFavorites()) return;
                    const activeDrag = draggedUrl();
                    if (!activeDrag || activeDrag === channel.url) return;
                    e.preventDefault();
                    if (e.dataTransfer) e.dataTransfer.dropEffect = 'move';
                    setDragOverUrl(channel.url);
                  }}
                  onDragLeave={() => {
                    if (dragOverUrl() === channel.url) {
                      setDragOverUrl(null);
                    }
                  }}
                  onDrop={(e) => {
                    if (!canDragFavorites()) return;
                    e.preventDefault();
                    const fromUrl = draggedUrl() || e.dataTransfer?.getData('text/plain') || '';
                    setDraggedUrl(null);
                    setDragOverUrl(null);
                    if (fromUrl && fromUrl !== channel.url) {
                      props.onReorderFavorites(fromUrl, channel.url);
                    }
                  }}
                  onDragEnd={() => {
                    setDraggedUrl(null);
                    setDragOverUrl(null);
                  }}
                >
                  <Show when={canDragFavorites()}>
                    <span
                      class={styles.dragHandle}
                      title="Arrastrar para reordenar"
                      aria-hidden="true"
                    >
                      <GripVerticalIcon size={13} />
                    </span>
                  </Show>

                  <div
                    role="button"
                    tabIndex={0}
                    class={styles.channelSelectBtn}
                    onClick={() => props.onSelectChannel(channel)}
                    onKeyDown={(e) => {
                      if (e.key === 'Enter' || e.key === ' ') {
                        e.preventDefault();
                        props.onSelectChannel(channel);
                      }
                    }}
                    aria-current={isActive() ? 'true' : undefined}
                  >
                    <span class={styles.channelNum}>{channel.number}</span>
                    <ChannelLogo channel={channel} />
                    <div class={styles.channelInfo}>
                      <div class={styles.channelTitleRow}>
                        <span class={styles.channelName}>{channel.name}</span>
                      </div>
                      <span class={styles.epgMiniTitle}>
                        {channel.mediaType === 'radio' ? 'Radio · ' : ''}
                        {epg()?.current?.title ||
                          (channel.mediaType === 'radio' ? 'Audio en vivo' : channel.group)}
                      </span>
                      <Show when={epg()?.current}>
                        <div class={styles.progressTrack} aria-hidden="true">
                          <div
                            class={styles.progressFill}
                            style={{ width: `${epg()!.progressPercent}%` }}
                          />
                        </div>
                      </Show>
                    </div>
                  </div>

                  <button
                    type="button"
                    class={`${styles.favBtn} ${isFav() ? styles.favBtnActive : ''}`}
                    onClick={() => props.onToggleFavorite(channel)}
                    aria-label={
                      isFav()
                        ? `Quitar ${channel.name} de favoritos`
                        : `Añadir ${channel.name} a favoritos`
                    }
                    aria-pressed={isFav()}
                  >
                    <StarIcon size={15} filled={isFav()} />
                  </button>
                </div>
              );
            }}
          </For>
        </Show>
      </div>
    </aside>
  );
};
