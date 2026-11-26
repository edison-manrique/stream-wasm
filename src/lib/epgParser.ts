import type { Channel, ChannelNowNext, EpgProgramme } from '../types/iptv';

// Parse XMLTV timestamp format: "20261126143000 +0000" or "20261126143000"
export function parseXmltvTimestamp(raw: string): number {
  const clean = raw.trim();
  const match = /^(\d{4})(\d{2})(\d{2})(\d{2})(\d{2})(\d{2})(?:\s*([+-])(\d{2})(\d{2}))?/.exec(clean);
  if (!match) {
    const parsed = Date.parse(clean);
    return Number.isNaN(parsed) ? 0 : parsed;
  }

  const year = parseInt(match[1], 10);
  const month = parseInt(match[2], 10) - 1;
  const day = parseInt(match[3], 10);
  const hour = parseInt(match[4], 10);
  const minute = parseInt(match[5], 10);
  const second = parseInt(match[6], 10);

  let utcMs = Date.UTC(year, month, day, hour, minute, second);

  if (match[7]) {
    const sign = match[7] === '+' ? 1 : -1;
    const tzHours = parseInt(match[8], 10);
    const tzMinutes = parseInt(match[9], 10);
    const offsetMs = sign * (tzHours * 60 + tzMinutes) * 60 * 1000;
    utcMs -= offsetMs;
  }

  return utcMs;
}

function decodeXmlEntities(input: string): string {
  return input
    .replace(/&amp;/g, '&')
    .replace(/&lt;/g, '<')
    .replace(/&gt;/g, '>')
    .replace(/&quot;/g, '"')
    .replace(/&apos;/g, "'")
    .replace(/&#(\d+);/g, (_m, code) => String.fromCharCode(parseInt(code, 10)));
}

function extractTagText(block: string, tag: string): string | undefined {
  const regex = new RegExp(`<${tag}(?:\\s[^>]*)?>([\\s\\S]*?)<\\/${tag}>`, 'i');
  const m = regex.exec(block);
  if (!m) return undefined;
  const stripped = m[1].replace(/<!\[CDATA\[([\s\S]*?)\]\]>/g, '$1').trim();
  return decodeXmlEntities(stripped) || undefined;
}

function extractAttr(attrs: string, name: string): string {
  const regex = new RegExp(`${name}=["']([^"']*)["']`, 'i');
  const m = regex.exec(attrs);
  return m ? decodeXmlEntities(m[1]) : '';
}

// Pure XMLTV parser (works in both Browser and Node without DOMParser dependency)
export function parseXmltv(xmlText: string): EpgProgramme[] {
  const programmes: EpgProgramme[] = [];
  const progRegex = /<programme\s+([^>]*)>([\s\S]*?)<\/programme>/gi;
  let match: RegExpExecArray | null;
  let idx = 0;

  while ((match = progRegex.exec(xmlText)) !== null) {
    const attrs = match[1];
    const body = match[2];
    const channelId = extractAttr(attrs, 'channel');
    const startRaw = extractAttr(attrs, 'start');
    const stopRaw = extractAttr(attrs, 'stop');
    const startMs = parseXmltvTimestamp(startRaw);
    const stopMs = parseXmltvTimestamp(stopRaw);

    if (!channelId || !startMs || !stopMs || stopMs <= startMs) continue;

    const title = extractTagText(body, 'title') || 'Emisión en directo';
    const subTitle = extractTagText(body, 'sub-title');
    const description = extractTagText(body, 'desc');
    const category = extractTagText(body, 'category');

    programmes.push({
      id: `epg_${idx++}_${channelId}_${startMs}`,
      channelId,
      title,
      subTitle,
      description,
      category,
      startMs,
      stopMs,
    });
  }

  programmes.sort((a, b) => a.startMs - b.startMs);
  return programmes;
}

export function getChannelNowNext(
  programmes: EpgProgramme[],
  channel: Channel,
  nowMs: number = Date.now(),
): ChannelNowNext {
  const keys = new Set<string>();
  if (channel.tvgId) keys.add(channel.tvgId.toLowerCase());
  if (channel.tvgName) keys.add(channel.tvgName.toLowerCase());
  keys.add(channel.name.toLowerCase());
  keys.add(channel.id.toLowerCase());

  const channelProgs = programmes.filter((p) => keys.has(p.channelId.toLowerCase()));

  let current: EpgProgramme | null = null;
  const upcoming: EpgProgramme[] = [];

  for (const prog of channelProgs) {
    if (prog.startMs <= nowMs && prog.stopMs > nowMs) {
      current = prog;
    } else if (prog.startMs > nowMs) {
      upcoming.push(prog);
    }
  }

  const next = upcoming.length > 0 ? upcoming[0] : null;
  let progressPercent = 0;
  let remainingMinutes = 0;

  if (current) {
    const total = Math.max(1, current.stopMs - current.startMs);
    const elapsed = Math.max(0, nowMs - current.startMs);
    progressPercent = Math.min(100, Math.max(0, (elapsed / total) * 100));
    remainingMinutes = Math.max(0, Math.ceil((current.stopMs - nowMs) / 60000));
  }

  return {
    current,
    next,
    upcoming: upcoming.slice(0, 8),
    progressPercent,
    remainingMinutes,
  };
}

export function formatTimeHHMM(ms: number): string {
  const d = new Date(ms);
  const hh = String(d.getHours()).padStart(2, '0');
  const mm = String(d.getMinutes()).padStart(2, '0');
  return `${hh}:${mm}`;
}

export function formatDurationMin(startMs: number, stopMs: number): string {
  const mins = Math.max(1, Math.round((stopMs - startMs) / 60000));
  if (mins < 60) return `${mins} min`;
  const h = Math.floor(mins / 60);
  const m = mins % 60;
  return m > 0 ? `${h} h ${m} min` : `${h} h`;
}

// Generates live-anchored EPG schedules when a playlist doesn't ship an external XMLTV feed
export function generateLiveEpgForChannels(
  channels: Channel[],
  anchorMs: number = Date.now(),
): EpgProgramme[] {
  const scheduleTemplates: Record<string, Array<{ title: string; desc: string; durMin: number }>> = {
    Noticias: [
      { title: 'Edición Directo 24H', desc: 'Cobertura informativa continua con análisis de actualidad internacional, economía y última hora.', durMin: 45 },
      { title: 'Pulso Global', desc: 'Corresponsales en vivo desde las principales capitales con el resumen de la jornada.', durMin: 45 },
      { title: 'Mesa de Análisis', desc: 'Debate plural sobre política, tecnología y tendencias sociales.', durMin: 60 },
      { title: 'Cierre Económico', desc: 'Mercados financieros, divisas y previsiones para la próxima sesión.', durMin: 30 },
    ],
    Cine: [
      { title: 'Horizonte de Cristal', desc: 'Drama contemporáneo rodado en 35mm sobre la memoria y la arquitectura urbana.', durMin: 90 },
      { title: 'Ciclo Director: Cortos Premiados', desc: 'Selección internacional de cine independiente restaurado en alta definición.', durMin: 45 },
      { title: 'Nocturno en Lisboa', desc: 'Thriller atmosférico ambientado en los años setenta.', durMin: 105 },
      { title: 'Detrás del Plano', desc: 'Documental sobre dirección de fotografía y sonido cinematográfico.', durMin: 45 },
    ],
    Documentales: [
      { title: 'Corrientes del Pacífico', desc: 'Expedición oceánica siguiendo rutas migratorias y arrecifes profundos.', durMin: 60 },
      { title: 'Ingeniería del Mañana', desc: 'Cómo se diseñan las infraestructuras ferroviarias y energéticas del siglo XXI.', durMin: 45 },
      { title: 'Atlas Sonoro', desc: 'Viaje acústico por los ecosistemas más remotos del planeta.', durMin: 45 },
      { title: 'Crónicas de la Órbita', desc: 'Observación terrestre desde satélites meteorológicos y estaciones espaciales.', durMin: 60 },
    ],
    Deportes: [
      { title: 'Zona Técnica en Vivo', desc: 'Análisis táctico, telemetría en pista y previa de la jornada.', durMin: 60 },
      { title: 'Grandes Clásicos: Archivo HD', desc: 'Revivimos encuentros históricos remasterizados en formato panorámico.', durMin: 90 },
      { title: 'Resumen Polideportivo', desc: 'Resultados de ciclismo, tenis, atletismo y baloncesto internacional.', durMin: 45 },
      { title: 'Entrevista de Vestuario', desc: 'Conversaciones en profundidad con entrenadores y atletas de élite.', durMin: 45 },
    ],
    Música: [
      { title: 'Sesiones Acústicas', desc: 'Directos íntimos grabados en estudio con sonido sin compresión.', durMin: 45 },
      { title: 'Electrónica Nocturna', desc: 'Selección continua de ambient, dub techno y música experimental.', durMin: 60 },
      { title: 'Escena Iberoamericana', desc: 'Videoclips y entrevistas con nuevas bandas de rock y folk alternativo.', durMin: 45 },
      { title: 'Archivo Sinfónico', desc: 'Conciertos completos desde auditorios europeos.', durMin: 90 },
    ],
    Radio: [
      { title: 'Ambient & Downtempo Session', desc: 'Selección continua de música electrónica atmosférica en emisión radiofónica.', durMin: 90 },
      { title: 'Selección Nocturna FM', desc: 'Bloque musical sin locución con mezclas continuas en alta fidelidad.', durMin: 60 },
      { title: 'Directo Estudio B', desc: 'Sesiones curadas por productores independientes en streaming de audio.', durMin: 60 },
      { title: 'Madrugada Acústica', desc: 'Paisajes sonoros, jazz contemporáneo y electrónica orgánica.', durMin: 60 },
    ],
    General: [
      { title: 'Emisión Continua en Directo', desc: 'Señal principal en vivo con programación cultural, magacín y actualidad.', durMin: 60 },
      { title: 'Espacio Cultural', desc: 'Reportajes sobre diseño, arquitectura, literatura y artes visuales.', durMin: 45 },
      { title: 'Crónica de Tarde', desc: 'Entrevistas, tecnología y reportajes de investigación.', durMin: 60 },
      { title: 'Edición Nocturna', desc: 'Resumen informativo y programación especial de cierre.', durMin: 45 },
    ],
  };

  // Floor anchor to 30-minute boundary minus 2 hours so timeline has past + current + future slots
  const halfHourMs = 30 * 60 * 1000;
  const gridOrigin = Math.floor(anchorMs / halfHourMs) * halfHourMs - 2 * 60 * 60 * 1000;
  const horizonMs = gridOrigin + 10 * 60 * 60 * 1000; // 10 hours window

  const out: EpgProgramme[] = [];

  channels.forEach((ch, chIdx) => {
    const channelKey = ch.tvgId || ch.id;
    const templates = scheduleTemplates[ch.group] || scheduleTemplates.General;
    // Stagger start per channel so not all programmes align identically
    let cursor = gridOrigin - (chIdx % 3) * 15 * 60 * 1000;
    let tplIdx = chIdx % templates.length;
    let seq = 0;

    while (cursor < horizonMs) {
      const tpl = templates[tplIdx % templates.length];
      const durMs = tpl.durMin * 60 * 1000;
      const startMs = cursor;
      const stopMs = cursor + durMs;

      out.push({
        id: `auto_${ch.id}_${seq++}`,
        channelId: channelKey,
        title: tpl.title,
        description: tpl.desc,
        category: ch.group,
        startMs,
        stopMs,
      });

      cursor = stopMs;
      tplIdx++;
    }
  });

  return out;
}
