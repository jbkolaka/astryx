# Astryx Themes (Dart/Flutter)

Dart/Flutter port of Astryx's `@astryxdesign/themes` source structure.

Theme token data and helpers are grouped directly in this module, with generated
per-variant token sets under `<variant>/`.

## Structure

- `index.dart` — public exports and theme registry
- `astryx_theme_data.dart` — `AstryxColorToken`, `AstryxPalette`, `AstryxThemeData`
- `astryx_theme.dart` — `AstryxTheme`, `AnimatedAstryxTheme`
- `astryx_layer.dart` — layer model (`AstryxLayer`, levels, surface resolution)
- `app_theme.dart` — Material bridge (`AstryxAppTheme`, `AstryxThemeController`)
- `themes.dart` — `AstryxThemeVariant` + `AstryxThemes` registry

## Generated variant data

- `<variant>/<variant>.dart` — one generated token set per Astryx theme
  (butter, chocolate, gothic, matcha, neutral, stone, y2k)

## Usage

```dart
import 'package:astryx/astryx.dart';

final theme = AstryxThemes.neutral;
final colors = theme.palette;
```

## Source of truth

- Web themes: `/home/jkolaka/astryx/packages/themes/<theme>/src/<theme>Theme.ts`

Regenerate the Dart token files when the web themes change:

```bash
node /home/jkolaka/astryx/tool/extract-theme-tokens.mjs
python3 /home/jkolaka/astryx/tool/generate_flutter_themes.py
dart format lib/src/themes
```
