/**
 * Design tokens — deep obsidian base with teal/cyan glow accents.
 */
export class Theme {
  static readonly BG_PRIMARY: string = '#0B0F19';
  static readonly BG_PRIMARY_END: string = '#000000';
  static readonly BG_SURFACE: string = '#111827';
  static readonly BG_CARD: string = 'rgba(17, 24, 39, 0.6)';
  static readonly BG_CARD_SOLID: string = '#111827';
  static readonly BG_ELEVATED: string = 'rgba(17, 24, 39, 0.85)';

  static readonly ACCENT: string = '#06B6D4';
  static readonly ACCENT_DIM: string = '#0D9488';
  static readonly ACCENT_GRADIENT_START: string = '#0D9488';
  static readonly ACCENT_GRADIENT_END: string = '#06B6D4';
  static readonly ACCENT_GLOW: string = 'rgba(13, 148, 136, 0.35)';
  static readonly ACCENT_GLOW_BRIGHT: string = 'rgba(6, 182, 212, 0.28)';

  static readonly TEXT_PRIMARY: string = '#FFFFFF';
  static readonly TEXT_SECONDARY: string = '#E5E7EB';
  static readonly TEXT_MUTED: string = '#9CA3AF';

  static readonly BORDER: string = 'rgba(229, 231, 235, 0.18)';
  static readonly BORDER_SUBTLE: string = 'rgba(229, 231, 235, 0.10)';
  static readonly BORDER_ACCENT: string = 'rgba(6, 182, 212, 0.55)';
  static readonly DIVIDER: string = 'rgba(156, 163, 175, 0.15)';

  static readonly SPACING_XS: number = 4;
  static readonly SPACING_SM: number = 8;
  static readonly SPACING_MD: number = 16;
  static readonly SPACING_LG: number = 24;
  static readonly SPACING_XL: number = 40;

  static readonly RADIUS_SM: number = 12;
  static readonly RADIUS_MD: number = 20;
  static readonly RADIUS_LG: number = 24;
  static readonly RADIUS_FULL: number = 999;

  static readonly BORDER_WIDTH: number = 1;

  static accentGradient(angle: number = 135): LinearGradientOptions {
    return {
      angle: angle,
      colors: [
        [Theme.ACCENT_GRADIENT_START, 0.0],
        [Theme.ACCENT_GRADIENT_END, 1.0]
      ]
    };
  }
}
