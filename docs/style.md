# Style

The Astryx design system expresses its visual language through design tokens
rather than hard-coded values, both in the web sources
(`/home/jkolaka/astryx/packages/themes/<theme>/src/<theme>Theme.ts`) and in the
generated Flutter token files.

## Token layers

- Foundations: colors, typography, motion, layout, grid (`lib/src/`)
- Semantic tokens: `AstryxPalette`, resolved per theme into `AstryxThemeData`
- Component tokens: component styles resolved via the per-component style
  helpers (for example `aButtonColors`, `aBadgeColors`)

## Conventions

- Widgets read tokens from the active `AstryxThemeData` via `AstryxTheme.of`.
- Component style helpers live next to the component (`<component>.styles.dart`)
  and accept the theme plus typed state/variant arguments.
- The Material bridge (`AstryxAppTheme`) maps semantic tokens onto Material's
  `ThemeData` / `ColorScheme` for hybrid apps.

## Theming

Seven variants: Butter, Chocolate, Gothic (dark-only), Matcha, Neutral, Stone,
Y2K. Each may carry light + dark palettes; Gothic is dark-only.

See `lib/src/themes/README.md` for the registry and resolution rules.
