import { For, Show, createEffect, createSignal, type Component } from 'solid-js';
import { getChannelNowNext, type Channel, type EpgProgramme } from 'stream-wasm';
import { CloseIcon, RadioIcon, SearchIcon, StarIcon } from './Icons';
import styles from '../styles/ChannelRail.module.css';

interface ChannelRailProps {
  channels: Channel[];
  filteredChannels: Channel[];
  categories: string[];
  activeCategory: string;
  searchQuery: string;
  activeChannelId: string;
  favorites: Set<string>;
  programmes: EpgProgramme[];
  hasEpg: boolean;
  nowMs: number;
  isOpenMobile: boolean;
  isFullscreen?: boolean;
  isOpenFullscreen?: boolean;
  hiddenUnavailableCount?: number;
  onSelectChannel: (channel: Channel) => void;
  onSelectCategory: (cat: string) => void;
  onSearchChange: (q: string) => void;
  onToggleFavorite: (channelId: string) => void;
  onRestoreUnavailable?: () => void;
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

  createEffect(() => {
    const activeId = props.activeChannelId;
    if (!activeId || !listRef) return;
    const activeEl = listRef.querySelector('[aria-current="true"]') as HTMLElement | null;
    activeEl?.scrollIntoView({ block: 'nearest' });
  });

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

        <div class={styles.categoryStrip} role="tablist" aria-label="Categorías de canales">
          <For each={props.categories}>
            {(cat) => (
              <button
                type="button"
                role="tab"
                aria-selected={props.activeCategory === cat}
                class={`${styles.catBtn} ${props.activeCategory === cat ? styles.catBtnActive : ''}`}
                onClick={() => props.onSelectCategory(cat)}
              >
                {cat}
              </button>
            )}
          </For>
        </div>

        <div class={styles.railMetaRow}>
          <span class="tabular">
            {props.filteredChannels.length} de {props.channels.length} canales
          </span>
          <Show
            when={(props.hiddenUnavailableCount ?? 0) > 0 && props.onRestoreUnavailable}
            fallback={<span>{props.activeCategory}</span>}
          >
            <button
              type="button"
              class={styles.restoreHiddenBtn}
              onClick={() => props.onRestoreUnavailable?.()}
              aria-label={`Mostrar ${props.hiddenUnavailableCount} canales ocultos sin señal`}
            >
              {props.hiddenUnavailableCount} ocultos · Mostrar
            </button>
          </Show>
        </div>
      </div>

      <div ref={listRef} class={styles.channelList} data-testid="channel-list">
        <Show
          when={props.filteredChannels.length > 0}
          fallback={
            <div class={styles.emptyState}>
              <span>No hay canales disponibles para el filtro actual.</span>
              <button
                type="button"
                class={styles.emptyResetBtn}
                onClick={() => {
                  props.onSearchChange('');
                  props.onSelectCategory('Todos');
                  if ((props.hiddenUnavailableCount ?? 0) > 0) {
                    props.onRestoreUnavailable?.();
                  }
                }}
              >
                {(props.hiddenUnavailableCount ?? 0) > 0
                  ? 'Mostrar todos (incl. ocultos)'
                  : 'Ver todos los canales'}
              </button>
            </div>
          }
        >
          <For each={props.filteredChannels}>
            {(channel) => {
              const isActive = () => props.activeChannelId === channel.id;
              const isFav = () => props.favorites.has(channel.id);
              const epg = () =>
                props.hasEpg ? getChannelNowNext(props.programmes, channel, props.nowMs) : null;

              return (
                <div class={`${styles.channelRow} ${isActive() ? styles.channelRowActive : ''}`}>
                  <button
                    type="button"
                    class={styles.channelSelectBtn}
                    onClick={() => props.onSelectChannel(channel)}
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
                        {epg()?.current?.title || (channel.mediaType === 'radio' ? 'Audio en vivo' : channel.group)}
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
                  </button>

                  <button
                    type="button"
                    class={`${styles.favBtn} ${isFav() ? styles.favBtnActive : ''}`}
                    onClick={() => props.onToggleFavorite(channel.id)}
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
