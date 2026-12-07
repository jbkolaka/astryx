# Astryx Design System for Flutter

A Flutter implementation of the [Astyx](https://github.com/jkolaka/astryx)
design system, ported from the Astryx web packages (`@astryxdesign/core` and
`@astryxdesign/themes`) and structured after the Carbon Flutter port
(`carbide`).

The port keeps the web system's token-first architecture: raw foundations,
semantic theme data, an inherited theme provider, contextual layers, and
token-styled components that read from the active theme instead of hard-coded
values. Stock Material widgets remain usable underneath via a small Material
bridge.

## Getting started

Add the design system to your app:

```dart
import 'package:astryx/astryx.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedAstryxTheme(
      data: AstryxThemes.neutral,
      child: MaterialApp(
        theme: AstryxAppTheme.buildThemeData(AstryxThemes.neutral),
        home: const Home(),
      ),
    );
  }
}
```

Read semantic tokens anywhere below an `AstryxTheme`:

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

## Theming

`AstryxTheme` (and its animated counterpart `AnimatedAstryxTheme`) provide the
immutable `AstryxThemeData` that components resolve their tokens from.

Built-in variants are registered in `AstryxThemes` and selectable through
`AstryxThemeVariant`:

| Variant     | Brightness      | Notes                                    |
| ----------- | --------------- | ---------------------------------------- |
| Butter      | light + dark    | Warm, soft, rounded                      |
| Chocolate   | light + dark    | Earthy browns, serif display face        |
| Gothic      | dark only       | Atmospheric, high-contrast               |
| Matcha      | light + dark    | Green, calm, botanical                   |
| Neutral     | light + dark    | Restrained default                       |
| Stone       | light + dark    | Cool, muted, architectural               |
| Y2K         | light + dark    | Flat, saturated, zero-radius            |

The Material bridge (`AstryxAppTheme`) maps semantic tokens onto Material's
`ThemeData`/`ColorScheme` so hybrid apps can mix `package:material_ui` widgets
with Astryx components.

## Components

Components follow the Carbon Flutter port's module layout and naming conventions:

```
lib/src/components/<component>/
├── <component>.props.dart
├── <component>.styles.dart
└── <component>.widget.dart
└── index.dart
```

Component APIs are prefixed with `A` (for example `AButton`, `AText`, `ACard`,
`ATabList`, `ATooltip`), with props classes (`AButtonProps`) and token-resolving
style helpers (`aButtonColors`).

Implemented components include: button, icon_button, card, clickable_card,
section, divider, heading, text, icon, link, kbd, spinner, badge, tooltip, switch,
and the internal enable/interactive primitives.

The remaining Astryx components are scaffolded from the web source via
`tool/generate_components.py` and can be hand-implemented incrementally.

## Development

Regenerate theme tokens from the web sources:

```bash
node tool/extract-theme-tokens.mjs
python3 tool/generate_flutter_themes.py
dart format lib/src/themes
```

Regenerate component scaffolds:

```bash
python3 tool/generate_components.py
```

Run checks:

```bash
dart format lib test tool
flutter analyze
flutter test
```
