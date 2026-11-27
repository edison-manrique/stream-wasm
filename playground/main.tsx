import { render } from 'solid-js/web';
import { registerSW } from 'virtual:pwa-register';
import './styles/index.css';
import App from './App';

registerSW({ immediate: true });

const root = document.getElementById('root');
if (root) {
  render(() => <App />, root);
}
