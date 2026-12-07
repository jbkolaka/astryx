# Astryx Motion (Dart/Flutter)

Astyx motion foundation: duration/easing tokens plus surface recipes.

## Structure

- `index.dart` — public exports / barrel (package entrypoint)
- `tokens.dart` — duration/easing tokens and helpers
- `surfaces.dart` — motion surface recipes (disclosure, contextual, expand, invoke, fade)

## Usage

```dart
import 'package:astryx/astryx.dart';

final duration = theme.motion.fast; // Duration
final curve = theme.motion.curve;   // Cubic
final surface = AstryxMotionSurface.contextual;
```

For Flutter widgets, use `Duration` + `Curve` with implicit/explicit animations
and resolve surface durations through the motion tokens.

## Source of truth

- Web motion tokens: `/home/jkolaka/astryx/packages/themes/<theme>/src/<theme>Theme.ts`
  (`motion.fast`, `motion.medium`, `motion.slow`, easing ratio).
