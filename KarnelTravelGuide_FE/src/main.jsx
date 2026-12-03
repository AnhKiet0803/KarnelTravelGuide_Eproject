import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'

import '@astryxdesign/core/reset.css';
import '@astryxdesign/core/astryx.css';
import 'bootstrap/dist/css/bootstrap.min.css';
import 'bootstrap-icons/font/bootstrap-icons.css';

import './styles/variables.css';
import './styles/global.css';

import { Theme } from '@astryxdesign/core/theme';
import { themes, defaultThemeSlug } from './astryx-themes';

import App from './App.jsx'

createRoot(document.getElementById('root')).render(
  <StrictMode>
    <Theme theme={themes[defaultThemeSlug]}>
      <App />
    </Theme>
  </StrictMode>,
)
