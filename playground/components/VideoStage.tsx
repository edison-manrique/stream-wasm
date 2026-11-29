import { For, Show, createEffect, createSignal, onCleanup, onMount, type Component } from 'solid-js';
import {
  IntegratedHlsPlayer,
  formatTimeHHMM,
  getChannelNowNext,
  type Channel,
  type EpgProgramme,
  type HlsQualityLevel,
  type PlaybackStatus,
  type PlayerTelemetry,
} from 'stream-wasm';
import {
  ChevronDownIcon,
  ChevronUpIcon,
  FullscreenIcon,
  MenuIcon,
  PauseIcon,
  PipIcon,
  PlayIcon,
  RadioIcon,
  RefreshIcon,
  VolumeIcon,
  VolumeMuteIcon,
} from './Icons';
import styles from '../styles/VideoStage.module.css';

interface VideoStageProps {
  channel: Channel | null;
  programmes: EpgProgramme[];
  hasEpg: boolean;
  nowMs: number;
  canStepChannels: boolean;
  fullscreenTarget?: () => HTMLElement | undefined;
  isFullscreen?: boolean;
  fullscreenRailOpen?: boolean;
  onToggleFullscreenRail?: () => void;
  onCloseFullscreenRail?: () => void;
  onChannelUnavailable?: (url: string) => void;
  onOpenEpg: () => void;
  onStepChannel: (delta: number) => void;
}

export const VideoStage: Component<VideoStageProps> = (props) => {
  let videoRef: HTMLVideoElement | undefined;
  let shellRef: HTMLDivElement | undefined;
  let spectrumCanvasRef: HTMLCanvasElement | undefined;
  let player: IntegratedHlsPlayer | null = null;

  const [status, setStatus] = createSignal<PlaybackStatus>('idle');
  const [errorMsg, setErrorMsg] = createSignal<string>('');
  const [isPaused, setIsPaused] = createSignal(false);
  const [isMuted, setIsMuted] = createSignal(false);
  const [volume, setVolume] = createSignal(0.85);
  const [levels, setLevels] = createSignal<HlsQualityLevel[]>([]);
  const [activeLevel, setActiveLevel] = createSignal(-1);
  const [isLive, setIsLive] = createSignal(true);
  const [atLiveEdge, setAtLiveEdge] = createSignal(true);
  const [localFullscreen, setLocalFullscreen] = createSignal(false);
  const [controlsPinned, setControlsPinned] = createSignal(true);
  const [radioLogoFailed, setRadioLogoFailed] = createSignal(false);
  const [telemetry, setTelemetry] = createSignal<PlayerTelemetry>({
    engineMode: 'wasm-mse',
    videoCodec: 'H.264 · AAC',
    resolution: 'Auto',
    bitrateKbps: 0,
    bufferSeconds: 0,
    wasmPackets: 0,
    wasmKeyframes: 0,
    isAudioOnly: false,
  });

  const fsActive = () => props.isFullscreen ?? localFullscreen();

  const isRadioView = () =>
    props.channel?.mediaType === 'radio' || Boolean(telemetry().isAudioOnly);

  const epg = () =>
    props.hasEpg && props.channel
      ? getChannelNowNext(props.programmes, props.channel, props.nowMs)
      : null;

  let hideTimer: number | undefined;
  let spectrumRaf: number | undefined;
  const fftScratch = new Uint8Array(64);
  const spectrumBarsScratch = new Float32Array(32);

  const bumpControls = () => {
    setControlsPinned(true);
    if (hideTimer) clearTimeout(hideTimer);
    hideTimer = window.setTimeout(() => {
      if (!isPaused() && !isRadioView() && status() !== 'error' && !props.fullscreenRailOpen) {
        setControlsPinned(false);
      }
    }, 2500);
  };

  onMount(() => {
    if (!videoRef) return;
    videoRef.volume = volume();

    player = new IntegratedHlsPlayer(videoRef, {
      onStatus: (nextStatus, err, sourceUrl) => {
        if (sourceUrl && props.channel?.url !== sourceUrl) {
          return;
        }
        setStatus(nextStatus);
        setErrorMsg(err || '');
        const curUrl = props.channel?.url;
        if (nextStatus === 'playing') {
          setIsPaused(false);
          bumpControls();
        } else if (nextStatus === 'paused') {
          setIsPaused(true);
          setControlsPinned(true);
        } else if (nextStatus === 'error') {
          if (curUrl && (!sourceUrl || sourceUrl === curUrl)) {
            props.onChannelUnavailable?.(curUrl);
          }
        }
      },
      onLevels: (lvls, activeIdx) => {
        setLevels(lvls);
        setActiveLevel(activeIdx);
      },
      onTelemetry: (t) => setTelemetry(t),
      onLiveState: (live, edge) => {
        setIsLive(live);
        setAtLiveEdge(edge);
      },
    });

    const onPlay = () => {
      setIsPaused(false);
      setStatus('playing');
    };
    const onPause = () => {
      setIsPaused(true);
      if (status() === 'playing') setStatus('paused');
    };
    const onWaiting = () => {
      if (status() === 'playing') setStatus('buffering');
    };
    const onPlaying = () => setStatus('playing');
    const onResumeCheck = () => {
      if (status() === 'buffering' && videoRef && !videoRef.paused && videoRef.readyState >= 3) {
        setStatus('playing');
      }
    };
    const onVolumeChange = () => {
      if (!videoRef) return;
      setIsMuted(videoRef.muted || videoRef.volume === 0);
      setVolume(videoRef.volume);
    };
    const onVideoDimensions = () => {
      if (!videoRef || isRadioView()) return;
      if (videoRef.videoWidth > 0 && videoRef.videoHeight > 0) {
        const nextRes = `${videoRef.videoWidth}×${videoRef.videoHeight}`;
        setTelemetry((prev) => (prev.resolution === nextRes ? prev : { ...prev, resolution: nextRes }));
      }
    };

    videoRef.addEventListener('play', onPlay);
    videoRef.addEventListener('pause', onPause);
    videoRef.addEventListener('waiting', onWaiting);
    videoRef.addEventListener('playing', onPlaying);
    videoRef.addEventListener('canplay', onResumeCheck);
    videoRef.addEventListener('timeupdate', onResumeCheck);
    videoRef.addEventListener('volumechange', onVolumeChange);
    videoRef.addEventListener('loadedmetadata', onVideoDimensions);
    videoRef.addEventListener('resize', onVideoDimensions);

    const onKeyDown = (e: KeyboardEvent) => {
      const target = e.target as HTMLElement | null;
      if (target && (target.tagName === 'INPUT' || target.tagName === 'TEXTAREA' || target.tagName === 'SELECT')) {
        return;
      }
      if (document.querySelector('[role="dialog"]')) {
        return;
      }
      if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'a') {
        e.preventDefault();
        window.getSelection()?.removeAllRanges();
        return;
      }
      if (e.code === 'Space' || e.key.toLowerCase() === 'k') {
        e.preventDefault();
        togglePlay();
      } else if (e.key.toLowerCase() === 'm') {
        e.preventDefault();
        toggleMute();
      } else if (e.key.toLowerCase() === 'f') {
        e.preventDefault();
        toggleFullscreen();
      } else if (e.key.toLowerCase() === 'c' && fsActive()) {
        e.preventDefault();
        props.onToggleFullscreenRail?.();
        bumpControls();
      } else if ((e.key === 'ArrowUp' || e.key === 'PageUp') && props.canStepChannels) {
        e.preventDefault();
        props.onStepChannel(-1);
        bumpControls();
      } else if ((e.key === 'ArrowDown' || e.key === 'PageDown') && props.canStepChannels) {
        e.preventDefault();
        props.onStepChannel(1);
        bumpControls();
      }
    };

    const unlockMobileOrientation = () => {
      try {
        (screen.orientation as ScreenOrientation & { unlock?: () => void })?.unlock?.();
      } catch {
        // Ignore unsupported orientation unlock
      }
    };

    const onFullscreenChange = () => {
      const fs = Boolean(document.fullscreenElement);
      setLocalFullscreen(fs);
      window.getSelection()?.removeAllRanges();
      if (fs) {
        bumpControls();
      } else {
        unlockMobileOrientation();
      }
    };

    window.addEventListener('keydown', onKeyDown);
    document.addEventListener('fullscreenchange', onFullscreenChange);

    let lastSpectrumDrawAt = 0;

    const renderSpectrumFrame = (timeMs: number) => {
      spectrumRaf = undefined;
      if (!isRadioView() || document.hidden) return;

      if (timeMs - lastSpectrumDrawAt >= 33) {
        lastSpectrumDrawAt = timeMs;
        const canvas = spectrumCanvasRef;
        if (canvas) {
          const ctx = canvas.getContext('2d');
          if (ctx) {
            const active = status() === 'playing' && !isPaused();
            const amp = active ? (isMuted() ? 0.55 : Math.max(0.35, volume())) : 0.08;
            const phase = timeMs * 0.0045;
            for (let i = 0; i < fftScratch.length; i++) {
              if (active) {
                const wave =
                  0.52 +
                  0.28 * Math.sin(phase + i * 0.37) +
                  0.2 * Math.cos(phase * 1.43 - i * 0.21);
                fftScratch[i] = Math.max(12, Math.min(255, Math.round(wave * amp * 235)));
              } else {
                fftScratch[i] = 18;
              }
            }

            const wasm = player?.getWasmEngine();
            const barCount = 32;
            let bars: Float32Array;
            if (wasm) {
              bars = wasm.computeSpectrumBars(fftScratch, barCount, spectrumBarsScratch);
            } else {
              for (let b = 0; b < barCount; b++) {
                spectrumBarsScratch[b] = fftScratch[b * 2] / 255;
              }
              bars = spectrumBarsScratch;
            }

            const w = canvas.width;
            const h = canvas.height;
            ctx.clearRect(0, 0, w, h);
            const gap = 4;
            const barW = (w - gap * (barCount - 1)) / barCount;
            ctx.fillStyle = active ? 'rgba(225, 29, 72, 0.85)' : 'rgba(255, 255, 255, 0.22)';
            for (let b = 0; b < barCount; b++) {
              const norm = Math.max(0.08, Math.min(1, bars[b]));
              const barH = Math.max(4, norm * (h - 6));
              const x = b * (barW + gap);
              const y = h - barH;
              ctx.fillRect(x, y, barW, barH);
            }
          }
        }
      }
      spectrumRaf = requestAnimationFrame(renderSpectrumFrame);
    };

    const syncSpectrumLoop = () => {
      if (isRadioView() && !document.hidden) {
        if (spectrumRaf === undefined) {
          spectrumRaf = requestAnimationFrame(renderSpectrumFrame);
        }
      } else if (spectrumRaf !== undefined) {
        cancelAnimationFrame(spectrumRaf);
        spectrumRaf = undefined;
      }
    };

    document.addEventListener('visibilitychange', syncSpectrumLoop);
    createEffect(() => {
      void isRadioView();
      syncSpectrumLoop();
    });

    onCleanup(() => {
      if (hideTimer) clearTimeout(hideTimer);
      if (spectrumRaf !== undefined) cancelAnimationFrame(spectrumRaf);
      window.removeEventListener('keydown', onKeyDown);
      document.removeEventListener('fullscreenchange', onFullscreenChange);
      document.removeEventListener('visibilitychange', syncSpectrumLoop);
      videoRef?.removeEventListener('play', onPlay);
      videoRef?.removeEventListener('pause', onPause);
      videoRef?.removeEventListener('waiting', onWaiting);
      videoRef?.removeEventListener('playing', onPlaying);
      videoRef?.removeEventListener('canplay', onResumeCheck);
      videoRef?.removeEventListener('timeupdate', onResumeCheck);
      videoRef?.removeEventListener('volumechange', onVolumeChange);
      videoRef?.removeEventListener('loadedmetadata', onVideoDimensions);
      videoRef?.removeEventListener('resize', onVideoDimensions);
      unlockMobileOrientation();
      player?.destroy();
    });
  });

  createEffect(() => {
    const ch = props.channel;
    if (ch && player) {
      setErrorMsg('');
      setRadioLogoFailed(false);
      setTelemetry({
        engineMode: ch.mediaType === 'radio' ? 'radio-audio' : 'wasm-mse',
        videoCodec: ch.mediaType === 'radio' ? 'Audio' : 'H.264 · AAC',
        resolution: ch.mediaType === 'radio' ? 'Solo audio' : 'Auto',
        bitrateKbps: 0,
        bufferSeconds: 0,
        wasmPackets: 0,
        wasmKeyframes: 0,
        isAudioOnly: ch.mediaType === 'radio',
      });
      player.load(ch.url, ch.mediaType);
    }
  });

  createEffect(() => {
    const open = props.fullscreenRailOpen;
    if (fsActive() && !open) {
      bumpControls();
    }
  });

  const togglePlay = async () => {
    if (!videoRef) return;
    if (videoRef.paused) {
      try {
        await videoRef.play();
      } catch {
        // Ignore browser gesture restrictions
      }
    } else {
      videoRef.pause();
    }
    bumpControls();
  };

  const toggleMute = () => {
    if (!videoRef) return;
    videoRef.muted = !videoRef.muted;
    setIsMuted(videoRef.muted);
    bumpControls();
  };

  const handleVolumeInput = (val: number) => {
    if (!videoRef) return;
    videoRef.volume = val;
    videoRef.muted = val === 0;
    setVolume(val);
    setIsMuted(val === 0);
  };

  const isMobileViewport = () => {
    if (typeof window === 'undefined') return false;
    return (
      window.matchMedia('(pointer: coarse)').matches ||
      Math.min(window.innerWidth, window.innerHeight) <= 900
    );
  };

  const lockLandscapeIfMobile = async () => {
    if (!isMobileViewport()) return;
    const orientation = screen.orientation as ScreenOrientation & {
      lock?: (mode: 'landscape' | 'portrait' | 'natural' | 'any') => Promise<void>;
    };
    try {
      await orientation?.lock?.('landscape');
    } catch {
      // Ignore desktop/iOS restrictions on Screen Orientation lock
    }
  };

  const toggleFullscreen = async () => {
    const target = props.fullscreenTarget?.() || shellRef;
    if (!target) return;
    if (document.fullscreenElement) {
      try {
        await document.exitFullscreen();
      } finally {
        try {
          (screen.orientation as ScreenOrientation & { unlock?: () => void })?.unlock?.();
        } catch {
          // Ignore unsupported unlock
        }
      }
      return;
    }

    try {
      if (typeof target.requestFullscreen === 'function') {
        await target.requestFullscreen();
        await lockLandscapeIfMobile();
      } else {
        const webkitVideo = videoRef as
          | (HTMLVideoElement & { webkitEnterFullscreen?: () => void })
          | undefined;
        webkitVideo?.webkitEnterFullscreen?.();
      }
    } catch {
      const webkitVideo = videoRef as
        | (HTMLVideoElement & { webkitEnterFullscreen?: () => void })
        | undefined;
      webkitVideo?.webkitEnterFullscreen?.();
    }
  };

  const togglePip = async () => {
    if (!videoRef || isRadioView()) return;
    try {
      if (document.pictureInPictureElement) {
        await document.exitPictureInPicture();
      } else if (document.pictureInPictureEnabled) {
        await videoRef.requestPictureInPicture();
      }
    } catch {
      // Ignore unsupported PiP
    }
  };

  const retryLoad = () => {
    if (props.channel && player) {
      player.load(props.channel.url, props.channel.mediaType);
    }
  };

  const handleSurfaceClick = () => {
    if (props.fullscreenRailOpen) {
      props.onCloseFullscreenRail?.();
    }
    bumpControls();
  };

  const handleSurfaceDblClick = (e: MouseEvent) => {
    const target = e.target as HTMLElement | null;
    if (target?.closest('button, input, select, a')) {
      return;
    }
    e.preventDefault();
    window.getSelection()?.removeAllRanges();
    void toggleFullscreen();
    bumpControls();
  };

  const handleStageMouseDown = (e: MouseEvent) => {
    const target = e.target as HTMLElement | null;
    if (target?.closest('input, textarea, select, [data-testid="no-signal-overlay"]')) {
      return;
    }
    if (e.detail > 1) {
      e.preventDefault();
      window.getSelection()?.removeAllRanges();
    }
  };

  const handleStageSelectStart = (e: Event) => {
    const target = e.target as HTMLElement | null;
    if (target?.closest('input, textarea, select, [data-testid="no-signal-overlay"]')) {
      return;
    }
    e.preventDefault();
  };

  return (
    <section
      class={`${styles.stage} ${fsActive() ? styles.fullscreenStage : ''}`}
      aria-label="Reproductor de televisión y radio en vivo"
    >
      <div
        ref={shellRef}
        class={`${styles.videoShell} ${fsActive() ? styles.fullscreenShell : ''} ${
          controlsPinned() || isPaused() || isRadioView() || status() === 'error' || props.fullscreenRailOpen
            ? styles.controlsVisible
            : ''
        }`}
        onMouseMove={bumpControls}
        onMouseEnter={bumpControls}
        onMouseLeave={() => {
          if (!isPaused() && !isRadioView() && status() !== 'error' && !props.fullscreenRailOpen) {
            if (hideTimer) clearTimeout(hideTimer);
            setControlsPinned(false);
          }
        }}
        onMouseDown={handleStageMouseDown}
        on:selectstart={handleStageSelectStart}
        onTouchStart={bumpControls}
        onDblClick={handleSurfaceDblClick}
        data-testid="video-shell"
      >
        <video
          ref={videoRef}
          class={isRadioView() ? styles.videoElementAudioOnly : styles.videoElement}
          playsinline
          onClick={handleSurfaceClick}
          data-testid="hls-video"
        />

        <Show when={isRadioView() && props.channel}>
          {(ch) => (
            <div class={styles.radioStage} data-testid="radio-stage" onClick={handleSurfaceClick}>
              <div class={styles.radioEmblem}>
                <Show
                  when={ch().logo && !radioLogoFailed()}
                  fallback={<RadioIcon size={34} />}
                >
                  <img
                    src={ch().logo}
                    alt={ch().name}
                    class={styles.radioLogo}
                    referrerPolicy="no-referrer"
                    onError={() => setRadioLogoFailed(true)}
                  />
                </Show>
              </div>
              <div class={styles.radioMeta}>
                <h2 class={styles.radioTitle}>{ch().name}</h2>
                <span class={styles.radioSubtitle}>
                  {epg()?.current?.title || `${ch().group} · Emisión de radio en vivo`}
                </span>
              </div>
              <canvas
                ref={spectrumCanvasRef}
                width={360}
                height={52}
                class={styles.spectrumCanvas}
                data-testid="radio-spectrum"
              />
              <Show when={status() === 'loading' || status() === 'buffering'}>
                <div class={styles.radioStatusInline} role="status" aria-live="polite">
                  <div class={styles.radioSpinner} aria-hidden="true" />
                  <span>
                    {status() === 'loading'
                      ? `Conectando con ${ch().name}...`
                      : 'Sincronizando audio en directo...'}
                  </span>
                </div>
              </Show>
            </div>
          )}
        </Show>

        <Show when={props.channel}>
          {(ch) => (
            <div class={styles.topScrim}>
              <div class={styles.channelHeadingGroup}>
                <span class={styles.channelOverlayName}>
                  {ch().number} · {ch().name}
                </span>
                <span class={styles.channelOverlayMeta}>
                  <span>{ch().mediaType === 'radio' ? 'Radio en vivo' : ch().group}</span>
                  <Show when={epg()?.current}>
                    <span aria-hidden="true">·</span>
                    <span>{epg()!.current!.title}</span>
                  </Show>
                </span>
              </div>

              <Show when={isLive()}>
                <span class={styles.liveBadge}>
                  <span class={styles.liveDot} aria-hidden="true" />
                  EN VIVO
                </span>
              </Show>
            </div>
          )}
        </Show>

        <Show when={!isRadioView() && (status() === 'loading' || status() === 'buffering')}>
          <div class={styles.centerOverlay} role="status" aria-live="polite">
            <div class={styles.spinner} aria-hidden="true" />
            <span class={styles.statusMessage}>
              {status() === 'loading'
                ? `Conectando con ${props.channel?.name || 'el canal'}...`
                : 'Sincronizando señal HLS...'}
            </span>
          </div>
        </Show>

        <Show when={status() === 'error'}>
          <div class={styles.centerOverlay} role="alert" data-testid="no-signal-overlay">
            <span class={styles.statusMessage} data-testid="no-signal-message">
              Sin señal
            </span>
            <span class={styles.statusSub}>
              {errorMsg() || 'No disponible por bloqueo CORS, GeoIP, error 404 o enlace caído.'}
            </span>
            <button type="button" class={styles.retryBtn} onClick={retryLoad}>
              <RefreshIcon size={15} />
              Reintentar señal
            </button>
          </div>
        </Show>

        <div class={styles.bottomControls}>
          <div class={styles.controlsLeft}>
            <button
              type="button"
              class={styles.ctrlBtn}
              onClick={(e) => {
                e.currentTarget.blur();
                void togglePlay();
              }}
              aria-label={isPaused() ? 'Reproducir' : 'Pausar'}
            >
              <Show when={isPaused()} fallback={<PauseIcon size={17} />}>
                <PlayIcon size={17} />
              </Show>
            </button>

            <div class={styles.volumeWrap}>
              <button
                type="button"
                class={styles.ctrlBtn}
                onClick={(e) => {
                  e.currentTarget.blur();
                  toggleMute();
                }}
                aria-label={isMuted() ? 'Activar sonido' : 'Silenciar'}
              >
                <Show when={isMuted()} fallback={<VolumeIcon size={17} />}>
                  <VolumeMuteIcon size={17} />
                </Show>
              </button>
              <input
                type="range"
                min="0"
                max="1"
                step="0.05"
                value={isMuted() ? 0 : volume()}
                aria-label="Control de volumen"
                class={styles.volumeSlider}
                onInput={(e) => {
                  handleVolumeInput(parseFloat(e.currentTarget.value));
                  bumpControls();
                }}
                onChange={(e) => e.currentTarget.blur()}
              />
            </div>

            <Show when={props.canStepChannels}>
              <button
                type="button"
                class={styles.ctrlBtn}
                onClick={(e) => {
                  e.currentTarget.blur();
                  props.onStepChannel(-1);
                  bumpControls();
                }}
                aria-label="Canal anterior"
                title="Canal anterior (↑)"
              >
                <ChevronUpIcon size={17} />
              </button>
              <button
                type="button"
                class={styles.ctrlBtn}
                onClick={(e) => {
                  e.currentTarget.blur();
                  props.onStepChannel(1);
                  bumpControls();
                }}
                aria-label="Siguiente canal"
                title="Siguiente canal (↓)"
              >
                <ChevronDownIcon size={17} />
              </button>
            </Show>

            <Show when={isLive() && !atLiveEdge()}>
              <button
                type="button"
                class={styles.liveEdgeBtn}
                onClick={(e) => {
                  e.currentTarget.blur();
                  player?.jumpToLiveEdge();
                  bumpControls();
                }}
              >
                Ir al vivo
              </button>
            </Show>
          </div>

          <div class={styles.controlsRight}>
            <span class={styles.telemetryText} data-testid="telemetry-text">
              {telemetry().resolution} · {telemetry().videoCodec}
              {telemetry().bitrateKbps > 0 ? ` · ${telemetry().bitrateKbps} kbps` : ''}
            </span>

            <Show when={fsActive() && props.onToggleFullscreenRail}>
              <button
                type="button"
                class={`${styles.canalesBtn} ${props.fullscreenRailOpen ? styles.canalesBtnActive : ''}`}
                onClick={(e) => {
                  e.currentTarget.blur();
                  props.onToggleFullscreenRail?.();
                  bumpControls();
                }}
                aria-label="Menú de canales"
                aria-expanded={Boolean(props.fullscreenRailOpen)}
                title="Menú de canales (C)"
              >
                <MenuIcon size={16} />
                <span>Canales</span>
              </button>
            </Show>

            <Show when={levels().length > 0}>
              <select
                class={styles.qualitySelect}
                aria-label="Calidad de video"
                value={activeLevel()}
                onMouseDown={bumpControls}
                onChange={(e) => {
                  const idx = parseInt(e.currentTarget.value, 10);
                  e.currentTarget.blur();
                  bumpControls();
                  void player?.setQualityLevel(idx);
                }}
              >
                <For each={levels()}>
                  {(lvl) => <option value={lvl.index}>{lvl.label}</option>}
                </For>
              </select>
            </Show>

            <Show when={!isRadioView()}>
              <button
                type="button"
                class={styles.ctrlBtn}
                onClick={(e) => {
                  e.currentTarget.blur();
                  void togglePip();
                  bumpControls();
                }}
                aria-label="Imagen sobre imagen"
              >
                <PipIcon size={17} />
              </button>

              <button
                type="button"
                class={styles.ctrlBtn}
                onClick={(e) => {
                  e.currentTarget.blur();
                  void toggleFullscreen();
                  bumpControls();
                }}
                aria-label={fsActive() ? 'Salir de pantalla completa' : 'Pantalla completa'}
                title={fsActive() ? 'Salir de pantalla completa (F)' : 'Pantalla completa (F)'}
              >
                <FullscreenIcon size={17} />
              </button>
            </Show>
          </div>
        </div>
      </div>

      <Show when={!fsActive() && props.hasEpg && props.channel}>
        {(ch) => (
          <div class={styles.epgStrip} data-testid="now-next-epg">
            <div class={styles.nowBlock}>
              <div class={styles.blockEyebrow}>
                <span>Ahora en {ch().name}</span>
                <Show when={epg()?.current}>
                  <span aria-hidden="true">·</span>
                  <span class="tabular">
                    {formatTimeHHMM(epg()!.current!.startMs)} – {formatTimeHHMM(epg()!.current!.stopMs)}
                  </span>
                </Show>
              </div>

              <h2 class={styles.nowTitle}>
                {epg()?.current?.title || 'Emisión continua en directo'}
              </h2>

              <p class={styles.nowDesc}>
                {epg()?.current?.description ||
                  `Señal en directo perteneciente a la categoría ${ch().group}.`}
              </p>

              <Show when={epg()?.current}>
                <div class={styles.progressRow}>
                  <div class={styles.epgTrack}>
                    <div
                      class={styles.epgFill}
                      style={{ width: `${epg()!.progressPercent}%` }}
                    />
                  </div>
                  <span class={styles.remainingText}>
                    Restan {epg()!.remainingMinutes} min
                  </span>
                </div>
              </Show>
            </div>

            <div class={styles.nextBlock}>
              <div class={styles.nextHeader}>
                <span class={styles.blockEyebrow}>A continuación</span>
                <button
                  type="button"
                  class={styles.openEpgBtn}
                  onClick={() => props.onOpenEpg()}
                >
                  Ver guía completa
                </button>
              </div>

              <Show
                when={epg()?.next}
                fallback={
                  <span class={styles.nowDesc}>
                    Sin programación posterior cargada para este canal.
                  </span>
                }
              >
                {(nextProg) => (
                  <>
                    <h3 class={styles.nextTitle}>{nextProg().title}</h3>
                    <div class={styles.upcomingMiniList}>
                      <For each={epg()?.upcoming.slice(0, 3) || []}>
                        {(item) => (
                          <div class={styles.upcomingRow}>
                            <span class={styles.upcomingTime}>
                              {formatTimeHHMM(item.startMs)}
                            </span>
                            <span class={styles.upcomingName}>{item.title}</span>
                          </div>
                        )}
                      </For>
                    </div>
                  </>
                )}
              </Show>
            </div>
          </div>
        )}
      </Show>
    </section>
  );
};
