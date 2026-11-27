import { For, Show, createSignal, type Component } from 'solid-js';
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
  onSelectChannel: (channel: Channel) => void;
  onSelectCategory: (cat: string) => void;
  onSearchChange: (q: string) => void;
  onToggleFavorite: (channelId: string) => void;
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
  return (
    <aside
      class={`${styles.rail} ${props.isOpenMobile ? styles.railOpen : ''}`}
      aria-label="Lista de canales IPTV"
    >
      <div class={styles.controlsHeader}>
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
          <span>{props.activeCategory}</span>
        </div>
      </div>

      <div class={styles.channelList} data-testid="channel-list">
        <Show
          when={props.filteredChannels.length > 0}
          fallback={
            <div class={styles.emptyState}>
              <span>No hay canales que coincidan con el filtro actual.</span>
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
