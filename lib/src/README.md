# Astryx Flutter theme system

This directory ports the Astryx web design system into Flutter. It follows the
same layering as the Carbon Flutter port (`carbide`): raw foundations, an
immutable theme-data object, an inherited theme provider, a contextual layer
model, and token-styled components.

```
lib/
├── astryx.dart                     # public barrel — everything
├── components.dart                 # public component barrel
├── theme.dart                      # public theme barrel
├── tokens.dart                     # public token barrel
└── src/
    ├── astryx.dart                 # core internal barrel
    ├── components/
    │   ├── enable/                 # enable scopes (AEnable)
    │   ├── internal/               # shared component internals (AInteractive, AColors)
    │   └── <component>/            # <component>.{props,styles,widget}.dart + index.dart
    ├── grid/                       # responsive grid tokens + grid widgets
    ├── layout/                     # spacing, radius, breakpoints, sizes
    ├── motion/                     # motion tokens + surface semantics
    ├── shared/                     # cross-component helpers (states, colors, fonts)
    ├── styles/                     # colors + shadows
    ├── themes/                     # theme data, provider, layer, app bridge, registry
    │   └── <variant>/             # per-variant theme data
    └── type/                       # typography tokens, scale, weights, font families
```

## Using a theme

```dart
import 'package:astryx/astryx.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final data = AstryxThemes.neutral;
    return AnimatedAstryxTheme(
      data: data,
      child: MaterialApp(
        theme: data.toThemeData(),
        home: const Home(),
      ),
    );
  }
}
```

Read tokens anywhere below `AstryxTheme`:

```dart
final theme = AstryxTheme.of(context);
final colors = theme.palette;

Container(
  padding: EdgeInsets.all(theme.spacing.s3),
  decoration: BoxDecoration(
    color: colors.backgroundCard,
    borderRadius: theme.radius.containerRadius,
    border: Border.all(color: colors.border),
    boxShadow: theme.shadows.lowElevation,
  ),
);
```

Use a layer to resolve the right surface automatically:

```dart
AstryxLayer(
  level: AstryxLayerLevel.raised,
  child: Builder(
    builder: (context) {
      final colors = context.astryxLayerColors;
      return ColoredBox(color: colors.background, child: ...);
    },
  ),
);
```

## Themes

| Name      | Brightness      | Notes                                   |
| --------- | --------------- | --------------------------------------- |
| Butter    | light + dark    | Warm, soft, rounded                     |
| Chocolate | light + dark    | Earthy browns, serif display face       |
| Gothic    | dark only       | Atmospheric, high-contrast              |
| Matcha    | light + dark    | Green, calm, botanical                  |
| Neutral   | light + dark    | Restrained default                      |
| Stone     | light + dark    | Cool, muted, architectural              |
| Y2K       | light + dark    | Flat, saturated, zero-radius            |

`AstryxThemes` exposes every variant (`AstryxThemes.butter`,
`AstryxThemes.butterDark`, …) and `AstryxThemeVariant` provides labels, light/dark
resolution, and lookup by name.

## Source of truth

Theme files are generated from `packages/themes/<theme>/src/<theme>Theme.ts`.
The generator resolves `var(--color-*)` references, converts CSS
`#RRGGBBAA` colors to Flutter ARGB, rem/px dimensions to logical pixels, and
`box-shadow` lists to `AstryxShadow`s. When the web themes change, regenerate the
Dart token files rather than editing them by hand:

```bash
node tool/extract-theme-tokens.mjs
python3 tool/generate_flutter_themes.py
dart format lib/src/themes
```
