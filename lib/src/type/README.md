# Astryx Type (Dart/Flutter)

Astyx type foundation: font families, weights, modular type scale, and text
styles resolved from the active theme.

## Structure

- `index.dart` — public exports / barrel
- `font_family.dart` — Astryx font family stacks and CSS list parsing
- `font_weight.dart` — Astryx font weights
- `scale.dart` — modular type scale / defaults
- `styles.dart` — type tokens as `TextStyle` values resolved per theme
- `tokens.dart` — token names

## Usage

```dart
import 'package:astryx/astryx.dart';

final style = theme.typography.body;
final heading = theme.typography.heading3;
```

## Source of truth

- Web type tokens: `/home/jkolaka/astryx/packages/themes/<theme>/src/<theme>Theme.ts`
  (`--text-*` font-size steps, ratio-based scale, font-family stacks).
