import { Show, createEffect, createMemo, createSignal, onCleanup, onMount } from 'solid-js';
import {
  addHiddenChannel,
  getChannelNowNext,
  mergeFavoriteChannels,
  normalizeFavoriteChannel,
  parseFavoritesImport,
  parseM3uPlaylist,
  removeHiddenChannelByUrl,
  reorderFavoriteChannels,
  serializeFavoritesM3u,
  toggleFavoriteChannel,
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
import { ChannelRail, type CategoryGroupOption } from './components/ChannelRail';
import { VideoStage } from './components/VideoStage';
import { EpgGuide } from './components/EpgGuide';
import { PlaylistModal } from './components/PlaylistModal';
import styles from './styles/App.module.css';

interface StoredPlaylistBundle {
  meta: PlaylistMeta;
  channels: Channel[];
  epgProgrammes?: EpgProgramme[];
}

const STORAGE_FAVS_LEGACY = 'stream_wasm_favorites_v2';
const STORAGE_FAVS_V3 = 'stream_wasm_favorites_v3';
const STORAGE_HIDDEN_V3 = 'stream_wasm_hidden_v3';
const STORAGE_PLAYLISTS = 'stream_wasm_playlists_v2';
const STORAGE_ACTIVE_PL = 'stream_wasm_active_playlist_v2';
const STORAGE_UNAVAILABLE = 'stream_wasm_unavailable_v2';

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

function loadInitialFavorites(seedChannels: Channel[]): Channel[] {
  try {
    const rawV3 = localStorage.getItem(STORAGE_FAVS_V3);
    if (rawV3) {
      const parsed = JSON.parse(rawV3);
      if (Array.isArray(parsed)) {
        const normalized: Channel[] = [];
        for (let i = 0; i < parsed.length; i++) {
          const item = parsed[i];
          if (item && typeof item === 'object') {
            const norm = normalizeFavoriteChannel(item as Partial<Channel>, normalized.length);
            if (norm) normalized.push(norm);
          }
        }
        return mergeFavoriteChannels([], normalized);
      }
    }

    // Migrate legacy ID-only favorites from active seed playlist once
    const rawLegacy = localStorage.getItem(STORAGE_FAVS_LEGACY);
    if (rawLegacy) {
      const legacyIds = JSON.parse(rawLegacy);
      if (Array.isArray(legacyIds)) {
        const idSet = new Set(legacyIds.filter((x) => typeof x === 'string'));
        const migrated = seedChannels.filter((c) => idSet.has(c.id));
        if (migrated.length > 0) {
          localStorage.setItem(STORAGE_FAVS_V3, JSON.stringify(migrated));
          return migrated;
        }
      }
    }
  } catch {
    // Ignore corrupted storage
  }
  return [];
}

function loadLegacyUnavailableUrls(favoriteUrls: Set<string>): Set<string> {
  try {
    const raw = localStorage.getItem(STORAGE_UNAVAILABLE);
    if (raw) {
      const parsed = JSON.parse(raw);
      if (Array.isArray(parsed)) {
        return new Set(
          parsed
            .filter((x): x is string => typeof x === 'string')
            .map((x) => x.trim())
            .filter((x) => x.length > 0 && !favoriteUrls.has(x)),
        );
      }
    }
  } catch {
    // Ignore corrupted storage
  }
  return new Set();
}

function loadInitialHiddenChannels(
  seedChannels: Channel[],
  favorites: Channel[],
  legacyUrls: Set<string>,
): Channel[] {
  const favUrlSet = new Set(favorites.map((c) => c.url.trim()));
  let loaded: Channel[] = [];
  try {
    const rawV3 = localStorage.getItem(STORAGE_HIDDEN_V3);
    if (rawV3) {
      const parsed = JSON.parse(rawV3);
      if (Array.isArray(parsed)) {
        for (let i = 0; i < parsed.length; i++) {
          const item = parsed[i];
          if (item && typeof item === 'object') {
            const norm = normalizeFavoriteChannel(item as Partial<Channel>, loaded.length);
            if (norm && !favUrlSet.has(norm.url.trim())) {
              loaded = addHiddenChannel(loaded, norm, favorites);
            }
          }
        }
      }
    }
  } catch {
    // Ignore corrupted storage
  }

  // Promote any legacy URL-only hidden channels found in active seed playlist
  if (legacyUrls.size > 0) {
    for (const ch of seedChannels) {
      if (legacyUrls.has(ch.url.trim())) {
        loaded = addHiddenChannel(loaded, ch, favorites);
      }
    }
  }
  return loaded;
}

function pickFirstAvailableChannelId(list: Channel[], hidden: Set<string>): string {
  const firstVisible = list.find((c) => !hidden.has(c.url.trim()));
  return firstVisible?.id || '';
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
  const initialFavs = loadInitialFavorites(initialActive.channels);
  const initialFavUrlSet = new Set(initialFavs.map((c) => c.url.trim()));
  const initialLegacyHidden = loadLegacyUnavailableUrls(initialFavUrlSet);
  const initialHidden = loadInitialHiddenChannels(
    initialActive.channels,
    initialFavs,
    initialLegacyHidden,
  );
  const initialHiddenUrlSet = new Set([
    ...initialHidden.map((c) => c.url.trim()),
    ...initialLegacyHidden,
  ]);

  const [bundles, setBundles] = createSignal<StoredPlaylistBundle[]>(initialBundles);
  const [activePlaylistId, setActivePlaylistId] = createSignal<string>(initialActive.meta.id);
  const [channels, setChannels] = createSignal<Channel[]>(initialActive.channels);
  const [customEpg, setCustomEpg] = createSignal<EpgProgramme[] | null>(
    initialActive.epgProgrammes ?? null,
  );
  const [activeChannelId, setActiveChannelId] = createSignal<string>(
    pickFirstAvailableChannelId(initialActive.channels, initialHiddenUrlSet),
  );

  let workspaceRef: HTMLElement | undefined;
  let noticeTimer: number | undefined;

  const [activeView, setActiveView] = createSignal<AppView>('player');
  const [importModalOpen, setImportModalOpen] = createSignal(false);
  const [railOpenMobile, setRailOpenMobile] = createSignal(false);
  const [isFullscreen, setIsFullscreen] = createSignal(false);
  const [fullscreenRailOpen, setFullscreenRailOpen] = createSignal(false);
  const [searchQuery, setSearchQuery] = createSignal('');
  const [activeCategory, setActiveCategory] = createSignal('Todos');
  const [favoriteChannels, setFavoriteChannels] = createSignal<Channel[]>(initialFavs);
  const [hiddenChannels, setHiddenChannels] = createSignal<Channel[]>(initialHidden);
  const [legacyHiddenUrls, setLegacyHiddenUrls] = createSignal<Set<string>>(initialLegacyHidden);
  const [favoriteNotice, setFavoriteNotice] = createSignal<string>('');
  const [nowMs, setNowMs] = createSignal(Date.now());
  const [isOnline, setIsOnline] = createSignal(
    typeof navigator !== 'undefined' ? navigator.onLine : true,
  );

  const showFavoriteNotice = (msg: string) => {
    setFavoriteNotice(msg);
    if (noticeTimer) clearTimeout(noticeTimer);
    noticeTimer = window.setTimeout(() => setFavoriteNotice(''), 3200);
  };

  const persistHidden = (nextHidden: Channel[], nextLegacy: Set<string>) => {
    try {
      localStorage.setItem(STORAGE_HIDDEN_V3, JSON.stringify(nextHidden));
      const allUrls = new Set([
        ...nextHidden.map((c) => c.url.trim()),
        ...nextLegacy,
      ]);
      localStorage.setItem(STORAGE_UNAVAILABLE, JSON.stringify(Array.from(allUrls)));
    } catch {
      // Ignore storage errors
    }
  };

  const promoteLegacyHiddenFromList = (list: Channel[]) => {
    const legacy = legacyHiddenUrls();
    if (legacy.size === 0) return;
    const favs = favoriteChannels();
    let nextHidden = hiddenChannels();
    let changed = false;
    for (const ch of list) {
      if (legacy.has(ch.url.trim())) {
        const updated = addHiddenChannel(nextHidden, ch, favs);
        if (updated !== nextHidden) {
          nextHidden = updated;
          changed = true;
        }
      }
    }
    if (changed) {
      setHiddenChannels(nextHidden);
      persistHidden(nextHidden, legacy);
    }
  };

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
    const onOnline = () => setIsOnline(true);
    const onOffline = () => setIsOnline(false);

    document.addEventListener('fullscreenchange', onFullscreenChange);
    window.addEventListener('online', onOnline);
    window.addEventListener('offline', onOffline);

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
          promoteLegacyHiddenFromList(parsed.channels);
          const hidden = hiddenUrlSet();
          setChannels(parsed.channels);
          setActiveChannelId((cur) => {
            const curVisible = parsed.channels.some((c) => c.id === cur && !hidden.has(c.url.trim()));
            if (curVisible) return cur;
            const curInFavs = favoriteChannels().some((c) => c.id === cur);
            if (curInFavs) return cur;
            return pickFirstAvailableChannelId(parsed.channels, hidden);
          });
        }
      } catch {
        // Keep bootstrap pe.m3u channels if offline
      }
    };
    void hydrateDefaultPePlaylist();

    onCleanup(() => {
      clearInterval(timer);
      if (noticeTimer) clearTimeout(noticeTimer);
      document.removeEventListener('fullscreenchange', onFullscreenChange);
      window.removeEventListener('online', onOnline);
      window.removeEventListener('offline', onOffline);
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

  const favoriteUrlSet = createMemo<Set<string>>(() => {
    return new Set(favoriteChannels().map((c) => c.url.trim()));
  });

  const hiddenUrlSet = createMemo<Set<string>>(() => {
    return new Set([
      ...hiddenChannels().map((c) => c.url.trim()),
      ...legacyHiddenUrls(),
    ]);
  });

  const visibleTotalCount = createMemo<number>(() => {
    const hidden = hiddenUrlSet();
    let count = 0;
    for (const ch of channels()) {
      if (!hidden.has(ch.url.trim())) count++;
    }
    return count;
  });

  const categorySummary = createMemo<{
    groups: CategoryGroupOption[];
    hasRadios: boolean;
  }>(() => {
    const counts = new Map<string, number>();
    const hidden = hiddenUrlSet();
    let hasRadios = false;
    for (const ch of channels()) {
      if (hidden.has(ch.url.trim())) continue;
      if (ch.mediaType === 'radio') hasRadios = true;
      if (ch.group && ch.group.toLowerCase() !== 'radio') {
        counts.set(ch.group, (counts.get(ch.group) ?? 0) + 1);
      }
    }
    const groups: CategoryGroupOption[] = Array.from(counts.entries()).map(([name, count]) => ({
      name,
      count,
    }));
    return { groups, hasRadios };
  });

  const matchesSearch = (ch: Channel, q: string, progs: EpgProgramme[], now: number): boolean => {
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
  };

  const filteredChannels = createMemo<Channel[]>(() => {
    const cat = activeCategory();
    const q = searchQuery().trim().toLowerCase();
    const hidden = hiddenUrlSet();
    const progs = programmes();
    const now = nowMs();

    if (cat === 'Favoritos') {
      return favoriteChannels().filter((ch) => matchesSearch(ch, q, progs, now));
    }

    if (cat === 'Ocultos') {
      return hiddenChannels().filter((ch) => matchesSearch(ch, q, progs, now));
    }

    return channels().filter((ch) => {
      if (hidden.has(ch.url.trim())) return false;
      if (cat === 'Radios' && ch.mediaType !== 'radio') return false;
      if (cat !== 'Todos' && cat !== 'Radios' && ch.group !== cat) return false;
      return matchesSearch(ch, q, progs, now);
    });
  });

  const activeChannel = createMemo<Channel | null>(() => {
    const id = activeChannelId();
    const hidden = hiddenUrlSet();
    const list = channels();
    const inPlaylist = list.find((c) => c.id === id);
    if (inPlaylist) return inPlaylist;
    const inFavs = favoriteChannels().find((c) => c.id === id);
    if (inFavs) return inFavs;
    const inHidden = hiddenChannels().find((c) => c.id === id);
    if (inHidden) return inHidden;
    return list.find((c) => !hidden.has(c.url.trim())) || list[0] || null;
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

  const persistFavorites = (next: Channel[]) => {
    try {
      localStorage.setItem(STORAGE_FAVS_V3, JSON.stringify(next));
    } catch {
      // Ignore storage errors
    }
  };

  const removeUrlFromHidden = (url: string) => {
    const key = url.trim();
    const nextHidden = removeHiddenChannelByUrl(hiddenChannels(), key);
    let nextLegacy = legacyHiddenUrls();
    const legacyChanged = nextLegacy.has(key);
    if (legacyChanged) {
      nextLegacy = new Set(nextLegacy);
      nextLegacy.delete(key);
      setLegacyHiddenUrls(nextLegacy);
    }
    if (nextHidden !== hiddenChannels() || legacyChanged) {
      setHiddenChannels(nextHidden);
      persistHidden(nextHidden, nextLegacy);
    }
  };

  const handleToggleFavorite = (channel: Channel) => {
    const key = channel.url.trim();
    const adding = !favoriteUrlSet().has(key);
    const next = toggleFavoriteChannel(favoriteChannels(), channel);
    setFavoriteChannels(next);
    persistFavorites(next);

    // Putting a hidden channel into favorites removes it from Ocultos
    if (adding && hiddenUrlSet().has(key)) {
      removeUrlFromHidden(key);
      showFavoriteNotice('Movido de Ocultos a Favoritos');
    }
  };

  const handleReorderFavorites = (fromUrl: string, toUrl: string) => {
    const next = reorderFavoriteChannels(favoriteChannels(), fromUrl, toUrl);
    if (next === favoriteChannels()) return;
    setFavoriteChannels(next);
    persistFavorites(next);
  };

  const handleExportFavorites = () => {
    const favs = favoriteChannels();
    if (favs.length === 0) return;
    const m3u = serializeFavoritesM3u(favs);
    const blob = new Blob([m3u], { type: 'audio/x-mpegurl;charset=utf-8' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = 'stream-wasm-favoritos.m3u';
    document.body.appendChild(a);
    a.click();
    a.remove();
    window.setTimeout(() => URL.revokeObjectURL(url), 1000);
    showFavoriteNotice(
      favs.length === 1 ? '1 favorito exportado' : `${favs.length} favoritos exportados`,
    );
  };

  const handleImportFavorites = (rawText: string) => {
    const parsed = parseFavoritesImport(rawText);
    if (parsed.length === 0) {
      showFavoriteNotice('Sin canales válidos');
      return;
    }
    const prevCount = favoriteChannels().length;
    const next = mergeFavoriteChannels(favoriteChannels(), parsed);
    const added = next.length - prevCount;
    setFavoriteChannels(next);
    persistFavorites(next);

    // Ensure imported favorites are removed from Ocultos if present
    for (const item of next) {
      if (hiddenUrlSet().has(item.url.trim())) {
        removeUrlFromHidden(item.url);
      }
    }

    showFavoriteNotice(
      added === 1
        ? '1 favorito añadido'
        : added > 1
          ? `${added} favoritos añadidos`
          : 'Los favoritos ya existían',
    );
  };

  const markChannelUnavailable = (url: string) => {
    const key = url.trim();
    if (!key) return;
    // Favorites and already-hidden channels must never be hidden/re-hidden on failure
    if (favoriteUrlSet().has(key) || hiddenUrlSet().has(key)) return;

    const current = activeChannel();
    const matched =
      channels().find((c) => c.url.trim() === key) ||
      (current && current.url.trim() === key ? current : null);

    if (matched) {
      const nextHidden = addHiddenChannel(hiddenChannels(), matched, favoriteChannels());
      if (nextHidden !== hiddenChannels()) {
        setHiddenChannels(nextHidden);
        persistHidden(nextHidden, legacyHiddenUrls());
      }
    } else {
      const nextLegacy = new Set(legacyHiddenUrls());
      nextLegacy.add(key);
      setLegacyHiddenUrls(nextLegacy);
      persistHidden(hiddenChannels(), nextLegacy);
    }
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

    promoteLegacyHiddenFromList(res.channels);
    const nextBundles = [...bundles(), newBundle];
    const hidden = hiddenUrlSet();
    setBundles(nextBundles);
    setActivePlaylistId(newId);
    setChannels(res.channels);
    setCustomEpg(res.epgProgrammes && res.epgProgrammes.length > 0 ? res.epgProgrammes : null);
    setActiveChannelId(pickFirstAvailableChannelId(res.channels, hidden));
    setActiveCategory('Todos');
    setSearchQuery('');
    setActiveView('player');
    persistBundles(nextBundles, newId);
  };

  const activateBundle = (playlistId: string) => {
    const found = bundles().find((b) => b.meta.id === playlistId);
    if (!found) return;
    promoteLegacyHiddenFromList(found.channels);
    const hidden = hiddenUrlSet();
    setActivePlaylistId(found.meta.id);
    setChannels(found.channels);
    setCustomEpg(found.epgProgrammes && found.epgProgrammes.length > 0 ? found.epgProgrammes : null);
    setActiveChannelId(pickFirstAvailableChannelId(found.channels, hidden));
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

      <Show when={!isOnline()}>
        <div class={styles.offlineBanner} role="status" data-testid="offline-banner">
          Sin conexión a internet — la interfaz y listas locales guardadas siguen disponibles.
        </div>
      </Show>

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
          visibleTotalCount={visibleTotalCount()}
          filteredChannels={filteredChannels()}
          categoryGroups={categorySummary().groups}
          hasRadios={categorySummary().hasRadios}
          activeCategory={activeCategory()}
          searchQuery={searchQuery()}
          activeChannelId={activeChannel()?.id || ''}
          favoriteUrls={favoriteUrlSet()}
          favoriteCount={favoriteChannels().length}
          hiddenCount={hiddenChannels().length}
          favoriteNotice={favoriteNotice()}
          programmes={programmes()}
          hasEpg={hasEpg()}
          nowMs={nowMs()}
          isOpenMobile={railOpenMobile()}
          isFullscreen={isFullscreen()}
          isOpenFullscreen={fullscreenRailOpen()}
          onSelectChannel={selectChannel}
          onSelectCategory={setActiveCategory}
          onSearchChange={setSearchQuery}
          onToggleFavorite={handleToggleFavorite}
          onReorderFavorites={handleReorderFavorites}
          onExportFavorites={handleExportFavorites}
          onImportFavorites={handleImportFavorites}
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
