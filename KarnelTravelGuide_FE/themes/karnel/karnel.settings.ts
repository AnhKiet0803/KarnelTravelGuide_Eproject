import {defineTheme} from '@astryxdesign/core/theme';
import {neutralTheme as base} from '@astryxdesign/theme-neutral/built';
import {karnelPaletteRefs as palette} from './tokens/karnel.palette-refs';

export const karnelSettings = defineTheme({
  extends: base,
  "name": "karnel-settings",
  "tokens": {
    "--color-background-surface": [
      palette.neutral.light[100],
      palette.neutral.dark[15]
    ],
    "--color-background-card": [
      palette.neutral.light[100],
      palette.neutral.dark[10]
    ],
    "--color-background-popover": [
      palette.neutral.light[100],
      palette.neutral.dark[10]
    ],
    "--color-background-muted": [
      palette.neutral.light[95],
      palette.neutral.dark[10]
    ],
    "--color-text-primary": [
      palette.neutral.light[0],
      palette.neutral.dark[100]
    ],
    "--color-text-disabled": [
      palette.neutral.light[60],
      palette.neutral.dark[35]
    ],
    "--color-icon-primary": [
      palette.neutral.light[0],
      palette.neutral.dark[100]
    ],
    "--color-icon-disabled": [
      palette.neutral.light[60],
      palette.neutral.dark[35]
    ],
    "--color-border-emphasized": [
      palette.neutral.light[85],
      palette.neutral.dark[35]
    ],
    "--color-skeleton": [
      palette.neutral.light[95],
      palette.neutral.dark[35]
    ],
    "--color-border": [
      palette.neutral.light[0] + '14',
      palette.neutral.dark[100] + '1a'
    ],
    "--color-overlay-hover": [
      palette.neutral.light[0] + '0d',
      palette.neutral.dark[100] + '0d'
    ],
    "--color-overlay-pressed": [
      palette.neutral.light[0] + '1a',
      palette.neutral.dark[100] + '1a'
    ],
    "--color-text-secondary": [
      palette.neutral.light[30],
      palette.neutral.dark[65]
    ],
    "--color-icon-secondary": [
      palette.neutral.light[45],
      palette.neutral.dark[65]
    ],
    "--color-accent": [
      palette.accent.light[25],
      palette.accent.dark[70]
    ],
    "--color-on-accent": [
      palette.neutral.light[100],
      palette.neutral.dark[5]
    ],
    "--color-accent-muted": [
      palette.accent.light[85],
      palette.accent.dark[30]
    ],
    "--color-text-accent": [
      palette.accent.light[35],
      palette.accent.dark[80]
    ],
    "--color-icon-accent": [
      palette.accent.light[35],
      palette.accent.dark[80]
    ],
    "--focus-outline-color": [
      palette.accent.light[25],
      palette.accent.dark[70]
    ],
    "--color-warning": [
      palette.warning.light[75],
      palette.warning.dark[75]
    ],
    "--color-on-warning": [
      palette.neutral.light[5],
      palette.neutral.dark[5]
    ],
    "--color-warning-muted": [
      palette.warning.light[85],
      palette.warning.dark[70] + '3d'
    ],
    "--color-text-warning": [
      palette.warning.light[35],
      palette.warning.dark[80]
    ],
    "--color-icon-warning": [
      palette.warning.light[35],
      palette.warning.dark[80]
    ],
    "--color-on-warning-muted": [
      palette.warning.light[25],
      palette.warning.dark[80]
    ],
    "--color-border-warning": [
      palette.warning.light[80],
      palette.warning.dark[65]
    ],
    "--color-error": [
      palette.danger.light[50],
      palette.danger.dark[50]
    ],
    "--color-on-error": [
      palette.neutral.light[100],
      palette.neutral.dark[100]
    ],
    "--color-error-muted": [
      palette.danger.light[85],
      palette.danger.dark[75] + '3d'
    ],
    "--color-text-error": [
      palette.danger.light[40],
      palette.danger.dark[80]
    ],
    "--color-icon-error": [
      palette.danger.light[40],
      palette.danger.dark[80]
    ],
    "--color-on-error-muted": [
      palette.danger.light[25],
      palette.danger.dark[80]
    ],
    "--color-border-error": [
      palette.danger.light[80],
      palette.danger.dark[65]
    ],
    "--color-info": [
      palette.info.light[60],
      palette.info.dark[60]
    ],
    "--color-on-info": [
      palette.neutral.light[5],
      palette.neutral.dark[5]
    ],
    "--color-info-muted": [
      palette.info.light[85],
      palette.info.dark[75] + '3d'
    ],
    "--color-text-info": [
      palette.info.light[35],
      palette.info.dark[80]
    ],
    "--color-icon-info": [
      palette.info.light[35],
      palette.info.dark[80]
    ],
    "--color-on-info-muted": [
      palette.info.light[25],
      palette.info.dark[80]
    ],
    "--color-border-info": [
      palette.info.light[80],
      palette.info.dark[65]
    ],
    "--radius-element": "10px",
    "--radius-inner": "6px",
    "--radius-container": "12px",
    "--radius-page": "28px"
  },
  "components": {
    "item": {
      "selected": {
        "--color-text-secondary": `light-dark(${palette.neutral.light[30]}, ${palette.neutral.dark[80]})`
      }
    },
    "tree-list-item": {
      "selected": {
        "--color-text-secondary": `light-dark(${palette.neutral.light[30]}, ${palette.neutral.dark[80]})`
      }
    },
    "file-input": {
      "mode:dropzone": {
        "--color-text-secondary": `light-dark(${palette.neutral.light[30]}, ${palette.neutral.dark[80]})`
      }
    },
    "citation": {
      "variant:number": {
        "--color-text-secondary": `light-dark(${palette.neutral.light[30]}, ${palette.neutral.dark[80]})`
      }
    },
    "segmented-control-item": {
      "base": {
        "--color-text-secondary": `light-dark(${palette.neutral.light[30]}, ${palette.neutral.dark[80]})`
      }
    }
  },
  "typography": {
    "body": {
      "family": "Inter",
      "fallbacks": "system-ui, sans-serif"
    },
    "heading": {
      "family": "Inter",
      "fallbacks": "system-ui, sans-serif"
    }
  }
});
