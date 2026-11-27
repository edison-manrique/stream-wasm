import { Show, createSignal, onCleanup, onMount, type Component } from 'solid-js';
import { CloseIcon, DownloadIcon } from './Icons';
import styles from '../styles/TopBar.module.css';

interface BeforeInstallPromptEvent extends Event {
  prompt: () => Promise<void>;
  userChoice: Promise<{ outcome: 'accepted' | 'dismissed' }>;
}

export const PWAInstallButton: Component = () => {
  const [installPrompt, setInstallPrompt] = createSignal<BeforeInstallPromptEvent | null>(null);
  const [isInstalled, setIsInstalled] = createSignal(false);
  const [isIOS, setIsIOS] = createSignal(false);
  const [showIOSGuide, setShowIOSGuide] = createSignal(false);

  onMount(() => {
    const nav = window.navigator as Navigator & { standalone?: boolean };
    const standalone =
      window.matchMedia('(display-mode: standalone)').matches || nav.standalone === true;
    setIsInstalled(standalone);

    const ua = window.navigator.userAgent;
    const ios =
      /iPad|iPhone|iPod/.test(ua) &&
      !(window as Window & { MSStream?: unknown }).MSStream;
    setIsIOS(ios && !standalone);

    const onBeforeInstall = (e: Event) => {
      e.preventDefault();
      setInstallPrompt(e as BeforeInstallPromptEvent);
    };

    const onInstalled = () => {
      setIsInstalled(true);
      setInstallPrompt(null);
      setShowIOSGuide(false);
    };

    window.addEventListener('beforeinstallprompt', onBeforeInstall);
    window.addEventListener('appinstalled', onInstalled);

    onCleanup(() => {
      window.removeEventListener('beforeinstallprompt', onBeforeInstall);
      window.removeEventListener('appinstalled', onInstalled);
    });
  });

  const handleInstall = async () => {
    const promptEv = installPrompt();
    if (promptEv) {
      await promptEv.prompt();
      const { outcome } = await promptEv.userChoice;
      if (outcome === 'accepted') {
        setInstallPrompt(null);
      }
      return;
    }
    if (isIOS()) {
      setShowIOSGuide(true);
    }
  };

  return (
    <Show when={!isInstalled() && (installPrompt() !== null || isIOS())}>
      <button
        type="button"
        class={styles.installBtn}
        onClick={() => void handleInstall()}
        aria-label="Instalar aplicación"
        title="Instalar stream-wasm como app"
        data-testid="pwa-install-btn"
      >
        <DownloadIcon size={15} />
        <span class={styles.installBtnText}>Instalar app</span>
      </button>

      <Show when={showIOSGuide()}>
        <div
          class={styles.iosModalBackdrop}
          role="dialog"
          aria-modal="true"
          aria-label="Instalar en iOS"
          onClick={() => setShowIOSGuide(false)}
        >
          <div class={styles.iosModalCard} onClick={(e) => e.stopPropagation()}>
            <div class={styles.iosModalHeader}>
              <span class={styles.iosModalTitle}>Instalar stream-wasm</span>
              <button
                type="button"
                class={styles.iosModalClose}
                aria-label="Cerrar instrucciones"
                onClick={() => setShowIOSGuide(false)}
              >
                <CloseIcon size={16} />
              </button>
            </div>
            <p class={styles.iosModalDesc}>
              En Safari, pulsa el botón <strong>Compartir</strong> y elige{' '}
              <strong>&ldquo;Añadir a pantalla de inicio&rdquo;</strong> para usar stream-wasm en pantalla completa sin barras del navegador.
            </p>
          </div>
        </div>
      </Show>
    </Show>
  );
};
