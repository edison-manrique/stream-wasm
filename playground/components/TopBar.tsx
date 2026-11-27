import { Show, type Component } from 'solid-js';
import type { AppView } from 'stream-wasm';
import { MenuIcon, PlusIcon } from './Icons';
import { PWAInstallButton } from './PWAInstallButton';
import styles from '../styles/TopBar.module.css';

interface TopBarProps {
  activeView: AppView;
  hasEpg: boolean;
  onSelectView: (view: AppView) => void;
  onOpenImport: () => void;
  onToggleRail: () => void;
  railOpen: boolean;
}

export const TopBar: Component<TopBarProps> = (props) => {
  return (
    <header class={styles.header}>
      <div class={styles.brandZone}>
        <button
          type="button"
          class={styles.mobileMenuBtn}
          onClick={() => props.onToggleRail()}
          aria-label={props.railOpen ? 'Ocultar lista de canales' : 'Mostrar lista de canales'}
          aria-expanded={props.railOpen}
        >
          <MenuIcon size={18} />
        </button>
        <button
          type="button"
          class={styles.brand}
          onClick={() => props.onSelectView('player')}
        >
          stream-wasm
        </button>
      </div>

      <Show when={props.hasEpg}>
        <nav class={styles.nav} aria-label="Navegación principal">
          <button
            type="button"
            class={`${styles.navBtn} ${props.activeView === 'epg' ? styles.navBtnActive : ''}`}
            onClick={() => props.onSelectView(props.activeView === 'epg' ? 'player' : 'epg')}
            aria-current={props.activeView === 'epg' ? 'page' : undefined}
          >
            Guía EPG
          </button>
        </nav>
      </Show>

      <div class={styles.actionZone}>
        <PWAInstallButton />
        <button
          type="button"
          class={styles.importBtn}
          aria-label="Importar lista"
          onClick={() => props.onOpenImport()}
        >
          <PlusIcon size={15} />
          <span class={styles.importBtnText}>Importar lista</span>
        </button>
      </div>
    </header>
  );
};
