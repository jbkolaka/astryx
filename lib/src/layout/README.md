# Astryx Layout (Dart/Flutter)

Astyx layout foundation: spacing, radius, breakpoints, sizes, and units.

## Structure

- `index.dart` — public exports / barrel (package entrypoint)
- `tokens.dart` — token name lists / spacing ladder metadata
- `convert.dart` — `rem` / `px` / percent conversion helpers
- `breakpoint.dart` — breakpoints and `BuildContext` extensions
- `spacing.dart` — spacing scale and fluid spacing
- `size.dart` — control / container sizes
- `border_radius.dart` — corner-radius tokens
- `layout_scale.dart` — layout-scale tokens

## Usage

```dart
import 'package:astryx/astryx.dart';

final spacing = theme.spacing.s3; // double
final radius = theme.radius.containerRadius;
final bp = context.astryxBreakpoint;
```

For Flutter widgets, spacing/radius are also available through the active
`AstryxThemeData`.
