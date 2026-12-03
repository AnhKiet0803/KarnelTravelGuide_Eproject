import { Theme } from '@astryxdesign/core/theme';
import { themes, defaultThemeSlug } from '../astryx-themes';

export function ThemeProvider({ theme = themes[defaultThemeSlug], children }) {
  return <Theme theme={theme}>{children}</Theme>;
}

export default ThemeProvider;
