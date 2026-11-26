import { For, Show, createMemo, createSignal, onMount, type Component } from 'solid-js';
import {
  formatDurationMin,
  formatTimeHHMM,
  type Channel,
  type EpgProgramme,
} from 'stream-wasm';
import styles from '../styles/EpgGuide.module.css';

interface EpgGuideProps {
  channels: Channel[];
  programmes: EpgProgramme[];
  activeChannelId: string;
  nowMs: number;
  onTuneChannel: (channel: Channel) => void;
  onBackToPlayer: () => void;
}

const PX_PER_MINUTE = 4; // 120px per 30-min slot
const SLOT_MINUTES = 30;
const SLOT_WIDTH = SLOT_MINUTES * PX_PER_MINUTE;

export const EpgGuide: Component<EpgGuideProps> = (props) => {
  let viewportRef: HTMLDivElement | undefined;
  const [selectedProg, setSelectedProg] = createSignal<{
    programme: EpgProgramme;
    channel: Channel;
  } | null>(null);

  // Timeline window: 2h before current rounded half-hour up to +8h ahead
  const timelineWindow = createMemo(() => {
    const halfHourMs = SLOT_MINUTES * 60 * 1000;
    const base = Math.floor(props.nowMs / halfHourMs) * halfHourMs;
    const startMs = base - 2 * 60 * 60 * 1000;
    const totalHours = 10;
    const endMs = startMs + totalHours * 60 * 60 * 1000;
    const slots: number[] = [];
    for (let t = startMs; t < endMs; t += halfHourMs) {
      slots.push(t);
    }
    const totalWidthPx = slots.length * SLOT_WIDTH;
    return { startMs, endMs, slots, totalWidthPx };
  });

  const nowOffsetPx = createMemo(() => {
    const win = timelineWindow();
    const mins = (props.nowMs - win.startMs) / 60000;
    return Math.max(0, Math.min(win.totalWidthPx, mins * PX_PER_MINUTE));
  });

  const scrollToNow = (smooth = true) => {
    if (!viewportRef) return;
    const targetX = Math.max(0, nowOffsetPx() - 180);
    viewportRef.scrollTo({
      left: targetX,
      behavior: smooth ? 'smooth' : 'auto',
    });
  };

  onMount(() => {
    scrollToNow(false);
  });

  const programmesForChannel = (ch: Channel) => {
    const win = timelineWindow();
    const keys = new Set<string>();
    if (ch.tvgId) keys.add(ch.tvgId.toLowerCase());
    if (ch.tvgName) keys.add(ch.tvgName.toLowerCase());
    keys.add(ch.name.toLowerCase());
    keys.add(ch.id.toLowerCase());

    return props.programmes.filter(
      (p) =>
        keys.has(p.channelId.toLowerCase()) &&
        p.stopMs > win.startMs &&
        p.startMs < win.endMs,
    );
  };

  return (
    <section class={styles.guideWrap} aria-label="Guía de programación EPG en vivo" data-testid="epg-guide">
      <div class={styles.toolbar}>
        <div class={styles.toolbarLeft}>
          <h1 class={styles.title}>Guía EPG en vivo</h1>
          <span class={styles.clockMeta}>
            Hora actual: {formatTimeHHMM(props.nowMs)}
          </span>
        </div>

        <div class={styles.toolbarActions}>
          <button type="button" class={styles.actionBtn} onClick={() => scrollToNow(true)}>
            Ir a ahora
          </button>
          <button type="button" class={styles.primaryBtn} onClick={() => props.onBackToPlayer()}>
            Volver al reproductor
          </button>
        </div>
      </div>

      <div ref={viewportRef} class={styles.gridViewport}>
        <div
          class={styles.gridCanvas}
          style={{ width: `${210 + timelineWindow().totalWidthPx}px` }}
        >
          {/* Sticky Time Ruler */}
          <div class={styles.rulerRow}>
            <div class={styles.cornerCell}>Canal</div>
            <div
              class={styles.timeSlotsTrack}
              style={{ width: `${timelineWindow().totalWidthPx}px` }}
            >
              <For each={timelineWindow().slots}>
                {(slotMs) => (
                  <div class={styles.timeSlotCell} style={{ width: `${SLOT_WIDTH}px` }}>
                    {formatTimeHHMM(slotMs)}
                  </div>
                )}
              </For>
            </div>
          </div>

          <div class={styles.rowsWrapper}>
            {/* Live Current-Time Hairline Cursor */}
            <div
              class={styles.nowLine}
              style={{ left: `${210 + nowOffsetPx()}px` }}
              aria-hidden="true"
            >
              <div class={styles.nowLineHead} />
            </div>

            {/* Channel Lanes */}
            <For each={props.channels}>
              {(ch) => {
                const isActive = () => ch.id === props.activeChannelId;
                const progs = () => programmesForChannel(ch);

                return (
                  <div class={styles.channelGridRow}>
                    <button
                      type="button"
                      class={`${styles.channelStickyCell} ${isActive() ? styles.channelStickyActive : ''}`}
                      onClick={() => props.onTuneChannel(ch)}
                    >
                      <span class={styles.epgChNum}>{ch.number}</span>
                      <span class={styles.epgChName}>{ch.name}</span>
                    </button>

                    <div
                      class={styles.programmesLane}
                      style={{ width: `${timelineWindow().totalWidthPx}px` }}
                    >
                      <For each={progs()}>
                        {(prog) => {
                          const win = timelineWindow();
                          const clampedStart = Math.max(prog.startMs, win.startMs);
                          const clampedStop = Math.min(prog.stopMs, win.endMs);
                          const leftPx = ((clampedStart - win.startMs) / 60000) * PX_PER_MINUTE;
                          const widthPx = Math.max(36, ((clampedStop - clampedStart) / 60000) * PX_PER_MINUTE - 4);
                          const isLive = () =>
                            prog.startMs <= props.nowMs && prog.stopMs > props.nowMs;

                          return (
                            <button
                              type="button"
                              class={`${styles.progCell} ${isLive() ? styles.progCellLive : ''}`}
                              style={{
                                left: `${leftPx}px`,
                                width: `${widthPx}px`,
                              }}
                              onClick={() => {
                                if (isLive()) {
                                  props.onTuneChannel(ch);
                                } else {
                                  setSelectedProg({ programme: prog, channel: ch });
                                }
                              }}
                            >
                              <span class={styles.progCellTitle}>{prog.title}</span>
                              <span class={styles.progCellTime}>
                                {formatTimeHHMM(prog.startMs)} – {formatTimeHHMM(prog.stopMs)}
                                {isLive() ? ' · En vivo' : ''}
                              </span>
                            </button>
                          );
                        }}
                      </For>
                    </div>
                  </div>
                );
              }}
            </For>
          </div>
        </div>
      </div>

      <Show when={selectedProg()}>
        {(sel) => (
          <div class={styles.detailDrawer} role="region" aria-label="Detalle del programa">
            <div class={styles.detailInfo}>
              <span class={styles.detailMeta}>
                {sel().channel.name} · {formatTimeHHMM(sel().programme.startMs)} –{' '}
                {formatTimeHHMM(sel().programme.stopMs)} ·{' '}
                {formatDurationMin(sel().programme.startMs, sel().programme.stopMs)}
              </span>
              <h2 class={styles.detailTitle}>{sel().programme.title}</h2>
              <Show when={sel().programme.description}>
                <p class={styles.detailDesc}>{sel().programme.description}</p>
              </Show>
            </div>
            <div class={styles.detailActions}>
              <button
                type="button"
                class={styles.primaryBtn}
                onClick={() => props.onTuneChannel(sel().channel)}
              >
                Sintonizar canal
              </button>
              <button
                type="button"
                class={styles.actionBtn}
                onClick={() => setSelectedProg(null)}
              >
                Cerrar
              </button>
            </div>
          </div>
        )}
      </Show>
    </section>
  );
};
