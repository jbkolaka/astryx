# Astryx Styles (Dart/Flutter)

Dart/Flutter port of Astryx's style foundations: colors and shadows.

This mirrors the original design-system style surface as Dart modules that
expose tokens/utilities for Flutter widgets. It is not a literal port of a Sass
compiler; it provides the same conceptual structure and values (colors, shadows,
elevation) in Dart.

## Structure

- `index.dart` — package entrypoint / barrel (mirrors the style entrypoint)
- `colors.dart` — color palette exports and CSS color parsing
- `shadows.dart` — elevation / inset shadow tokens

## Usage

```dart
import 'package:astryx/astryx.dart';

final color = AstryxColors.parse('#0F172AFF');
final shadow = theme.shadows.lowElevation;
```

## Source of truth

- Web styles: `/home/jkolaka/astryx/packages/themes/<theme>/src/<theme>Theme.ts`
  (color tokens such as `--color-background-*`, `--color-text-*`, `--color-border-*`)
