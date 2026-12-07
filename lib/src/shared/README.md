# Astryx Shared (Flutter)

Shared helpers used across Astryx components and foundations.

## Structure

- `index.dart` — public exports / barrel
- `design_tokens.dart` — interaction states (`AWidgetState`), shared color
  helpers, font helpers, disabled opacity

## Usage

```dart
import 'package:astryx/astryx.dart';

final state = resolveWidgetState(
  enabled: true,
  selected: widget.value,
);
```

## Source of truth

- Web shared tokens: `/home/jkolaka/astryx/packages/themes/<theme>/src/<theme>Theme.ts`
