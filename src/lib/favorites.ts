import type { Channel } from '../types/iptv';
import { parseM3uPlaylist } from './m3uParser';

function escapeAttr(val: string): string {
  return val.replace(/"/g, "'").replace(/[\r\n]+/g, ' ').trim();
}

export function normalizeFavoriteChannel(raw: Partial<Channel>, fallbackIndex = 0): Channel | null {
  const url = typeof raw.url === 'string' ? raw.url.trim() : '';
  if (!url || !/^(https?:\/\/|\/)/i.test(url)) return null;
  const name = (typeof raw.name === 'string' ? raw.name.trim() : '') || `Favorito ${fallbackIndex + 1}`;
  const group = (typeof raw.group === 'string' ? raw.group.trim() : '') || (raw.mediaType === 'radio' ? 'Radio' : 'General');
  const number =
    typeof raw.number === 'string' && raw.number.trim()
      ? raw.number.trim()
      : String(fallbackIndex + 1).padStart(3, '0');
  const id =
    typeof raw.id === 'string' && raw.id.trim()
      ? raw.id.trim()
      : `fav_${fallbackIndex + 1}_${name.toLowerCase().replace(/[^a-z0-9]+/g, '_')}`;

  return {
    id,
    number,
    name,
    url,
    logo: typeof raw.logo === 'string' && raw.logo.trim() ? raw.logo.trim() : undefined,
    group,
    tvgId: typeof raw.tvgId === 'string' && raw.tvgId.trim() ? raw.tvgId.trim() : undefined,
    tvgName: typeof raw.tvgName === 'string' && raw.tvgName.trim() ? raw.tvgName.trim() : undefined,
    language: typeof raw.language === 'string' && raw.language.trim() ? raw.language.trim() : undefined,
    mediaType: raw.mediaType === 'radio' ? 'radio' : 'tv',
    isLive: raw.isLive ?? true,
  };
}

export function toggleFavoriteChannel(list: Channel[], channel: Channel): Channel[] {
  const targetUrl = channel.url.trim();
  const exists = list.some((c) => c.url.trim() === targetUrl);
  if (exists) {
    return list.filter((c) => c.url.trim() !== targetUrl);
  }
  const normalized = normalizeFavoriteChannel(channel, list.length);
  return normalized ? [...list, normalized] : list;
}

export function reorderFavoriteChannels(list: Channel[], fromUrl: string, toUrl: string): Channel[] {
  const fromIdx = list.findIndex((c) => c.url.trim() === fromUrl.trim());
  const toIdx = list.findIndex((c) => c.url.trim() === toUrl.trim());
  if (fromIdx < 0 || toIdx < 0 || fromIdx === toIdx) return list;

  const next = list.slice();
  const [moved] = next.splice(fromIdx, 1);
  next.splice(toIdx, 0, moved);
  return next;
}

export function mergeFavoriteChannels(existing: Channel[], incoming: Channel[]): Channel[] {
  const seen = new Set(existing.map((c) => c.url.trim()));
  const next = existing.slice();
  for (const item of incoming) {
    const norm = normalizeFavoriteChannel(item, next.length);
    if (!norm) continue;
    const key = norm.url.trim();
    if (seen.has(key)) continue;
    seen.add(key);
    next.push(norm);
  }
  return next;
}

export function serializeFavoritesM3u(list: Channel[]): string {
  const lines: string[] = ['#EXTM3U'];
  for (let i = 0; i < list.length; i++) {
    const ch = list[i];
    const attrs: string[] = [];
    if (ch.tvgId) attrs.push(`tvg-id="${escapeAttr(ch.tvgId)}"`);
    if (ch.tvgName) attrs.push(`tvg-name="${escapeAttr(ch.tvgName)}"`);
    if (ch.number) attrs.push(`tvg-chno="${escapeAttr(ch.number)}"`);
    if (ch.logo) attrs.push(`tvg-logo="${escapeAttr(ch.logo)}"`);
    if (ch.group) attrs.push(`group-title="${escapeAttr(ch.group)}"`);
    if (ch.mediaType === 'radio') attrs.push('radio="true"');
    const attrPart = attrs.length > 0 ? ` ${attrs.join(' ')}` : '';
    const safeName = ch.name.replace(/[\r\n]+/g, ' ').trim();
    lines.push(`#EXTINF:-1${attrPart},${safeName}`);
    lines.push(ch.url.trim());
  }
  return `${lines.join('\n')}\n`;
}

export function parseFavoritesImport(rawText: string): Channel[] {
  const trimmed = rawText.trim();
  if (!trimmed) return [];

  if (trimmed.startsWith('[') || trimmed.startsWith('{')) {
    try {
      const parsed = JSON.parse(trimmed) as unknown;
      const arr = Array.isArray(parsed)
        ? parsed
        : parsed && typeof parsed === 'object' && Array.isArray((parsed as { favorites?: unknown[] }).favorites)
          ? (parsed as { favorites: unknown[] }).favorites
          : parsed && typeof parsed === 'object' && Array.isArray((parsed as { channels?: unknown[] }).channels)
            ? (parsed as { channels: unknown[] }).channels
            : [];
      const out: Channel[] = [];
      for (let i = 0; i < arr.length; i++) {
        const entry = arr[i];
        if (entry && typeof entry === 'object') {
          const norm = normalizeFavoriteChannel(entry as Partial<Channel>, out.length);
          if (norm) out.push(norm);
        }
      }
      return mergeFavoriteChannels([], out);
    } catch {
      // Fall back to M3U parser if invalid JSON
    }
  }

  const parsedM3u = parseM3uPlaylist(trimmed);
  return mergeFavoriteChannels([], parsedM3u.channels);
}

export function addHiddenChannel(
  hiddenList: Channel[],
  channel: Channel,
  favoriteList: Channel[],
): Channel[] {
  const key = channel.url.trim();
  if (!key) return hiddenList;
  if (favoriteList.some((f) => f.url.trim() === key)) return hiddenList;
  if (hiddenList.some((h) => h.url.trim() === key)) return hiddenList;
  const normalized = normalizeFavoriteChannel(channel, hiddenList.length);
  return normalized ? [...hiddenList, normalized] : hiddenList;
}

export function removeHiddenChannelByUrl(hiddenList: Channel[], url: string): Channel[] {
  const key = url.trim();
  if (!key) return hiddenList;
  if (!hiddenList.some((h) => h.url.trim() === key)) return hiddenList;
  return hiddenList.filter((h) => h.url.trim() !== key);
}
