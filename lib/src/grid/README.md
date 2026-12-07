# Astryx Grid (Dart/Flutter)

Dart/Flutter port of Astryx's grid foundation.

This mirrors the original grid structure as Dart modules.

## Structure

- `index.dart` — public exports / barrel
- `config.dart` — grid configuration (columns, gutter, breakpoints)
- `breakpoint.dart` — breakpoint helpers
- `css_grid.dart` — CSS-grid style layout widgets
- `flex_grid.dart` — flex-grid style layout widgets
- `mixins.dart` — layout helpers

## Usage

```dart
import 'package:astryx/astryx.dart';

final grid = AstryxCssGrid(
  children: [
    AstryxColumn(span: 4, child: Text('A')),
    AstryxColumn(span: 4, child: Text('B')),
    AstryxColumn(span: 8, child: Text('C')),
  ],
);
```

Responsive spans:

```dart
AstryxColumn(
  span: 4,
  md: 8,
  lg: 12,
  child: ...,
);
```

See `lib/src/grid/` for the implementation and the foundations modules for
breakpoints, spacing and sizing.
