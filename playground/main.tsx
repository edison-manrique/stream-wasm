import { render } from 'solid-js/web';
import './styles/index.css';
import App from './App';

if (typeof window !== 'undefined' && 'serviceWorker' in navigator) {
  window.addEventListener('load', () => {
    navigator.serviceWorker.register('./sw.js', { scope: './' }).catch(() => {
      // Ignore service worker registration errors in unsupported/restricted contexts
    });
  });
}

const root = document.getElementById('root');
if (root) {
  render(() => <App />, root);
}
