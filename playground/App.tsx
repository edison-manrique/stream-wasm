import { Show, createEffect, createMemo, createSignal, onCleanup, onMount } from 'solid-js';
import {
  getChannelNowNext,
  parseM3uPlaylist,
  toProxiedUrl,
  type AppView,
  type Channel,
  type EpgProgramme,
  type PlaylistMeta,
} from 'stream-wasm';
import {
  DEFAULT_CHANNELS,
  DEFAULT_PE_M3U_URL,
  DEFAULT_PLAYLIST_META,
} from './data/defaultPlaylist';
import { TopBar } from './components/TopBar';
import { ChannelRail } from './components/ChannelRail';
import { VideoStage } from './components/VideoStage';
import { EpgGuide } from './components/EpgGuide';
import { PlaylistModal } from './components/PlaylistModal';
import styles from './styles/App.module.css';

interface StoredPlaylistBundle {
  meta: PlaylistMeta;
  channels: Channel[];
  epgProgrammes?: EpgProgramme[];
}

const STORAGE_FAVS = 'stream_wasm_favorites_v2';
const STORAGE_PLAYLISTS = 'stream_wasm_playlists_v2';
const STORAGE_ACTIVE_PL = 'stream_wasm_active_playlist_v2';
const STORAGE_UNAVAILABLE = 'stream_wasm_unavailable_v2';

function loadInitialFavorites(): Set<string> {
  try {
    const raw = localStorage.getItem(STORAGE_FAVS);
    if (raw) {
      const parsed = JSON.parse(raw);
      if (Array.isArray(parsed)) return new Set(parsed.filter((x) => typeof x === 'string'));
    }
  } catch {
    // Ignore corrupted storage
  }
  return new Set();
}

function loadUnavailableUrls(): Set<string> {
  try {
    const raw = localStorage.getItem(STORAGE_UNAVAILABLE);
    if (raw) {
      const parsed = JSON.parse(raw);
      if (Array.isArray(parsed)) return new Set(parsed.filter((x) => typeof x === 'string'));
    }
  } catch {
    // Ignore corrupted storage
  }
  return new Set();
}

function loadSavedBundles(): StoredPlaylistBundle[] {
  const defaultBundle: StoredPlaylistBundle = {
    meta: DEFAULT_PLAYLIST_META,
    channels: DEFAULT_CHANNELS,
  };
  try {
    const raw = localStorage.getItem(STORAGE_PLAYLISTS);
    if (raw) {
      const parsed = JSON.parse(raw) as StoredPlaylistBundle[];
      if (Array.isArray(parsed) && parsed.length > 0) {
        const custom = parsed
          .filter((b) => b.meta && !b.meta.isDefault && Array.isArray(b.channels))
          .map((b) => ({
            ...b,
            channels: b.channels.map((c) => ({
              ...c,
              mediaType: c.mediaType || 'tv',
            })),
          }));
        return [defaultBundle, ...custom];
      }
    }
  } catch {
    // Ignore corrupted storage
  }
  return [defaultBundle];
}

export default function App() {
  const initialBundles = loadSavedBundles();
  const savedActiveId = (() => {
    try {
      return localStorage.getItem(STORAGE_ACTIVE_PL) || DEFAULT_PLAYLIST_META.id;
    } catch {
      return DEFAULT_PLAYLIST_META.id;
    }
  })();
  const initialActive =
    initialBundles.find((b) => b.meta.id === savedActiveId) || initialBundles[0];

  const [bundles, setBundles] = createSignal<StoredPlaylistBundle[]>(initialBundles);
  const [activePlaylistId, setActivePlaylistId] = createSignal<string>(initialActive.meta.id);
  const [channels, setChannels] = createSignal<Channel[]>(initialActive.channels);
  const [customEpg, setCustomEpg] = createSignal<EpgProgramme[] | null>(
    initialActive.epgProgrammes ?? null,
  );
  const [activeChannelId, setActiveChannelId] = createSignal<string>(
    initialActive.channels[0]?.id || '',
  );

  let workspaceRef: HTMLElement | undefined;

  const [activeView, setActiveView] = createSignal<AppView>('player');
  const [importModalOpen, setImportModalOpen] = createSignal(false);
  const [railOpenMobile, setRailOpenMobile] = createSignal(false);
  const [isFullscreen, setIsFullscreen] = createSignal(false);
  const [fullscreenRailOpen, setFullscreenRailOpen] = createSignal(false);
  const [searchQuery, setSearchQuery] = createSignal('');
  const [activeCategory, setActiveCategory] = createSignal('Todos');
  const [favorites, setFavorites] = createSignal<Set<string>>(loadInitialFavorites());
  const [unavailableUrls, setUnavailableUrls] = createSignal<Set<string>>(loadUnavailableUrls());
  const [nowMs, setNowMs] = createSignal(Date.now());

  onMount(() => {
    const timer = window.setInterval(() => {
      setNowMs(Date.now());
    }, 15000);

    const onFullscreenChange = () => {
      const fs = Boolean(document.fullscreenElement);
      setIsFullscreen(fs);
      if (!fs) {
        setFullscreenRailOpen(false);
      }
    };
    document.addEventListener('fullscreenchange', onFullscreenChange);

    const ctrl = new AbortController();
    const hydrateDefaultPePlaylist = async () => {
      try {
        let m3uText = '';
        try {
          const direct = await fetch(DEFAULT_PE_M3U_URL, { mode: 'cors', signal: ctrl.signal });
          if (direct.ok) m3uText = await direct.text();
        } catch {
          const proxied = await fetch(toProxiedUrl(DEFAULT_PE_M3U_URL), { signal: ctrl.signal });
          if (proxied.ok) m3uText = await proxied.text();
        }
        if (!m3uText || ctrl.signal.aborted) return;

        const parsed = parseM3uPlaylist(m3uText);
        if (parsed.channels.length === 0) return;

        const updatedMeta: PlaylistMeta = {
          ...DEFAULT_PLAYLIST_META,
          channelCount: parsed.channels.length,
          epgUrl: parsed.epgUrl,
          updatedAt: Date.now(),
        };

        setBundles((prev) =>
          prev.map((b) =>
            b.meta.id === DEFAULT_PLAYLIST_META.id
              ? { meta: updatedMeta, channels: parsed.channels }
              : b,
          ),
        );

        if (activePlaylistId() === DEFAULT_PLAYLIST_META.id) {
          setChannels(parsed.channels);
          setActiveChannelId((cur) =>
            parsed.channels.some((c) => c.id === cur) ? cur : parsed.channels[0]?.id || '',
          );
        }
      } catch {
        // Keep bootstrap pe.m3u channels if offline
      }
    };
    void hydrateDefaultPePlaylist();

    onCleanup(() => {
      clearInterval(timer);
      document.removeEventListener('fullscreenchange', onFullscreenChange);
      ctrl.abort();
    });
  });

  // Solo mostrar programas reales de XMLTV; si la lista no tiene EPG, queda vacío
  const programmes = createMemo<EpgProgramme[]>(() => {
    const custom = customEpg();
    return custom && custom.length > 0 ? custom : [];
  });

  const hasEpg = createMemo<boolean>(() => programmes().length > 0);

  createEffect(() => {
    if (!hasEpg() && activeView() === 'epg') {
      setActiveView('player');
    }
  });

  const categories = createMemo<string[]>(() => {
    const groups = new Set<string>();
    const hidden = unavailableUrls();
    let hasRadios = false;
    for (const ch of channels()) {
      if (hidden.has(ch.url)) continue;
      if (ch.mediaType === 'radio') hasRadios = true;
      if (ch.group && ch.group.toLowerCase() !== 'radio') groups.add(ch.group);
    }
    return ['Todos', 'Favoritos', ...(hasRadios ? ['Radios'] : []), ...Array.from(groups)];
  });

  const hiddenUnavailableCount = createMemo<number>(() => {
    const hidden = unavailableUrls();
    if (hidden.size === 0) return 0;
    let count = 0;
    for (const ch of channels()) {
      if (hidden.has(ch.url)) count++;
    }
    return count;
  });

  const filteredChannels = createMemo<Channel[]>(() => {
    const cat = activeCategory();
    const q = searchQuery().trim().toLowerCase();
    const favs = favorites();
    const hidden = unavailableUrls();
    const progs = programmes();
    const now = nowMs();

    return channels().filter((ch) => {
      if (hidden.has(ch.url)) return false;
      if (cat === 'Favoritos' && !favs.has(ch.id)) return false;
      if (cat === 'Radios' && ch.mediaType !== 'radio') return false;
      if (cat !== 'Todos' && cat !== 'Favoritos' && cat !== 'Radios' && ch.group !== cat) return false;
      if (!q) return true;

      if (
        ch.name.toLowerCase().includes(q) ||
        ch.number.toLowerCase().includes(q) ||
        ch.group.toLowerCase().includes(q)
      ) {
        return true;
      }

      if (progs.length === 0) return false;
      const nowNext = getChannelNowNext(progs, ch, now);
      return Boolean(nowNext.current?.title.toLowerCase().includes(q));
    });
  });

  const activeChannel = createMemo<Channel | null>(() => {
    const list = channels();
    return list.find((c) => c.id === activeChannelId()) || list[0] || null;
  });

  const persistBundles = (nextBundles: StoredPlaylistBundle[], nextActiveId: string) => {
    try {
      const customOnly = nextBundles.filter((b) => !b.meta.isDefault);
      localStorage.setItem(STORAGE_PLAYLISTS, JSON.stringify(customOnly));
      localStorage.setItem(STORAGE_ACTIVE_PL, nextActiveId);
    } catch {
      // Ignore storage quota errors on huge playlists
    }
  };

  const toggleFavorite = (channelId: string) => {
    const next = new Set(favorites());
    if (next.has(channelId)) {
      next.delete(channelId);
    } else {
      next.add(channelId);
    }
    setFavorites(next);
    try {
      localStorage.setItem(STORAGE_FAVS, JSON.stringify(Array.from(next)));
    } catch {
      // Ignore storage errors
    }
  };

  const persistUnavailable = (next: Set<string>) => {
    try {
      localStorage.setItem(STORAGE_UNAVAILABLE, JSON.stringify(Array.from(next)));
    } catch {
      // Ignore storage errors
    }
  };

  const markChannelUnavailable = (url: string) => {
    if (!url || unavailableUrls().has(url)) return;
    const next = new Set(unavailableUrls());
    next.add(url);
    setUnavailableUrls(next);
    persistUnavailable(next);
  };

  const markChannelAvailable = (url: string) => {
    if (!url || !unavailableUrls().has(url)) return;
    const next = new Set(unavailableUrls());
    next.delete(url);
    setUnavailableUrls(next);
    persistUnavailable(next);
  };

  const restoreUnavailableChannels = () => {
    if (unavailableUrls().size === 0) return;
    const next = new Set<string>();
    setUnavailableUrls(next);
    persistUnavailable(next);
  };

  const selectChannel = (channel: Channel) => {
    setActiveChannelId(channel.id);
    setRailOpenMobile(false);
    if (activeView() !== 'player') {
      setActiveView('player');
    }
  };

  const stepChannel = (delta: number) => {
    const list = filteredChannels();
    if (list.length === 0) return;
    if (list.length === 1 && list[0].id === activeChannelId()) return;
    const idx = list.findIndex((c) => c.id === activeChannelId());
    const nextIdx =
      idx < 0
        ? delta >= 0
          ? 0
          : list.length - 1
        : (idx + delta + list.length) % list.length;
    setActiveChannelId(list[nextIdx].id);
  };

  const handleImportPlaylist = (res: {
    name: string;
    channels: Channel[];
    epgProgrammes?: EpgProgramme[];
    sourceUrl?: string;
    epgUrl?: string;
  }) => {
    const newId = `pl_${Date.now()}`;
    const newMeta: PlaylistMeta = {
      id: newId,
      name: res.name,
      sourceUrl: res.sourceUrl,
      epgUrl: res.epgUrl,
      channelCount: res.channels.length,
      updatedAt: Date.now(),
      isDefault: false,
    };

    const newBundle: StoredPlaylistBundle = {
      meta: newMeta,
      channels: res.channels,
      epgProgrammes: res.epgProgrammes,
    };

    const nextBundles = [...bundles(), newBundle];
    setBundles(nextBundles);
    setActivePlaylistId(newId);
    setChannels(res.channels);
    setCustomEpg(res.epgProgrammes && res.epgProgrammes.length > 0 ? res.epgProgrammes : null);
    setActiveChannelId(res.channels[0]?.id || '');
    setActiveCategory('Todos');
    setSearchQuery('');
    setActiveView('player');
    persistBundles(nextBundles, newId);
  };

  const activateBundle = (playlistId: string) => {
    const found = bundles().find((b) => b.meta.id === playlistId);
    if (!found) return;
    setActivePlaylistId(found.meta.id);
    setChannels(found.channels);
    setCustomEpg(found.epgProgrammes && found.epgProgrammes.length > 0 ? found.epgProgrammes : null);
    setActiveChannelId(found.channels[0]?.id || '');
    setActiveCategory('Todos');
    setSearchQuery('');
    setActiveView('player');
    persistBundles(bundles(), found.meta.id);
  };

  const deleteBundle = (playlistId: string) => {
    const next = bundles().filter((b) => b.meta.id !== playlistId);
    setBundles(next);
    if (activePlaylistId() === playlistId) {
      activateBundle(DEFAULT_PLAYLIST_META.id);
    } else {
      persistBundles(next, activePlaylistId());
    }
  };

  const restoreDefaultPlaylist = () => {
    activateBundle(DEFAULT_PLAYLIST_META.id);
  };

  return (
    <div class={styles.shell}>
      <TopBar
        activeView={activeView()}
        hasEpg={hasEpg()}
        onSelectView={(v) => {
          setActiveView(v);
          setRailOpenMobile(false);
        }}
        onOpenImport={() => setImportModalOpen(true)}
        onToggleRail={() => setRailOpenMobile((prev) => !prev)}
        railOpen={railOpenMobile()}
      />

      <main
        ref={workspaceRef}
        class={`${styles.workspace} ${isFullscreen() ? styles.workspaceFullscreen : ''}`}
      >
        <Show when={railOpenMobile() && !isFullscreen()}>
          <div
            class={styles.mobileBackdrop}
            onClick={() => setRailOpenMobile(false)}
            aria-hidden="true"
          />
        </Show>

        <ChannelRail
          channels={channels()}
          filteredChannels={filteredChannels()}
          categories={categories()}
          activeCategory={activeCategory()}
          searchQuery={searchQuery()}
          activeChannelId={activeChannel()?.id || ''}
          favorites={favorites()}
          programmes={programmes()}
          hasEpg={hasEpg()}
          nowMs={nowMs()}
          isOpenMobile={railOpenMobile()}
          isFullscreen={isFullscreen()}
          isOpenFullscreen={fullscreenRailOpen()}
          hiddenUnavailableCount={hiddenUnavailableCount()}
          onSelectChannel={selectChannel}
          onSelectCategory={setActiveCategory}
          onSearchChange={setSearchQuery}
          onToggleFavorite={toggleFavorite}
          onRestoreUnavailable={restoreUnavailableChannels}
          onCloseFullscreen={() => setFullscreenRailOpen(false)}
        />

        <Show when={activeView() === 'player'}>
          <VideoStage
            channel={activeChannel()}
            programmes={programmes()}
            hasEpg={hasEpg()}
            nowMs={nowMs()}
            canStepChannels={filteredChannels().length > 1}
            fullscreenTarget={() => workspaceRef}
            isFullscreen={isFullscreen()}
            fullscreenRailOpen={fullscreenRailOpen()}
            onToggleFullscreenRail={() => setFullscreenRailOpen((v) => !v)}
            onCloseFullscreenRail={() => setFullscreenRailOpen(false)}
            onChannelUnavailable={markChannelUnavailable}
            onChannelAvailable={markChannelAvailable}
            onOpenEpg={() => setActiveView('epg')}
            onStepChannel={stepChannel}
          />
        </Show>

        <Show when={activeView() === 'epg' && hasEpg()}>
          <EpgGuide
            channels={filteredChannels().length > 0 ? filteredChannels() : channels()}
            programmes={programmes()}
            activeChannelId={activeChannel()?.id || ''}
            nowMs={nowMs()}
            onTuneChannel={selectChannel}
            onBackToPlayer={() => setActiveView('player')}
          />
        </Show>

        <Show when={activeView() === 'playlists'}>
          <PlaylistModal
            mode="page"
            savedPlaylists={bundles().map((b) => b.meta)}
            activePlaylistId={activePlaylistId()}
            onImport={handleImportPlaylist}
            onSelectSaved={activateBundle}
            onDeleteSaved={deleteBundle}
            onRestoreDefault={restoreDefaultPlaylist}
          />
        </Show>
      </main>

      <Show when={importModalOpen()}>
        <PlaylistModal
          mode="modal"
          savedPlaylists={bundles().map((b) => b.meta)}
          activePlaylistId={activePlaylistId()}
          onImport={handleImportPlaylist}
          onSelectSaved={activateBundle}
          onDeleteSaved={deleteBundle}
          onRestoreDefault={restoreDefaultPlaylist}
          onClose={() => setImportModalOpen(false)}
        />
      </Show>
    </div>
  );
}
