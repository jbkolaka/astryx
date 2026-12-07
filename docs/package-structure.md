# Package structure

The Astryx design system in this repository is intentionally layered on top of
the raw design sources in the companion web repository
(`/home/jkolaka/astryx`). The Flutter port keeps the same layering in
`lib/src/`:

## Layer 0: Foundations (design tokens)

These modules have minimal or zero dependency on the rest of the design system
and use the Astryx design language as their single source of truth.

- `lib/src/styles` — colors, shadows
- `lib/src/type` — typography
- `lib/src/motion` — motion
- `lib/src/layout` — spacing, radius, breakpoints, sizes
- `lib/src/grid` — grid
- `lib/src/shared` — shared helpers / interaction states

## Layer 1: Theme

- `lib/src/themes` — `AstryxThemeData`, `AstryxTheme` / `AnimatedAstryxTheme`,
  layers, Material bridge (`AstryxAppTheme`)

## Layer 2: Components

- `lib/src/components` — design-system components built on the theme layer

## Public surface

- `lib/astryx.dart` — full public barrel (foundations, themes, layers, components)
- `lib/tokens.dart` — token modules
- `lib/theme.dart` — theme modules
- `lib/components.dart` — component modules

See `lib/src/README.md` and the module READMEs under `lib/src/` for the
per-module structure.
