# Astryx Components (Flutter)

A Flutter implementation of the Astryx design system components, kept in
parity with the Astryx web package (`@astryxdesign/core`): the same components,
arguments and behavior, written as idiomatic Flutter widgets.

This lives in this repository under `lib/src/` and is meant to be used as the
shared Astryx component layer for Flutter apps.

## Install

Add the design system to your Flutter app:

```yaml
dependencies:
  flutter:
    sdk: flutter
  material_ui: ^1.1.0
```

## Set Up

Astyx's visual style is driven by design tokens provided by `AstryxThemeData`,
consumed through the inherited `AstryxTheme` / `AnimatedAstryxTheme` providers,
and mapped onto Material through `AstryxAppTheme`.

```dart
import 'package:astryx/astryx.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedAstryxTheme(
      data: AstryxThemes.neutral,
      child: MaterialApp(
        theme: AstryxAppTheme.buildThemeData(AstryxThemes.neutral),
        home: const HomePage(),
      ),
    );
  }
}
```

## Use

Prefer the package barrel; per-component imports are available for narrow
dependencies.

```dart
import 'package:astryx/astryx.dart';

class Demo extends StatelessWidget {
  const Demo({super.key});

  @override
  Widget build(BuildContext context) {
    return AButton(label: 'Save', onPressed: () {});
  }
}
```

Components are plain Flutter widgets: typed constructor arguments, Flutter-native
callbacks/layout/semantics, and token resolution through the active
`AstryxThemeData`.

## Component mapping (Astyx web -> Flutter)

| Astryx web (`@astryxdesign/core`)        | Flutter (`lib/src/components`)    |
| --------------------------------------- | -------------------------------- |
| `<Button>` / `<IconButton>`            | `AButton` / `AIconButton`        |
| `<Card>` / `<ClickableCard>`           | `ACard` / `AClickableCard`      |
| `<Text>` / `<Heading>`                 | `AText` / `AHeading`            |
| `<Badge>` / `<StatusDot>` / `<Spinner>` | `ABadge` / `AStatusDot` / `ASpinner` |
| `<Tabs>` / `<TabList>`                 | `ATabs` / `ATabList`             |
| `<Dialog>`                             | `ADialog`                        |
| `<Toast>` / `<Popover>` / `<Tooltip>` | `AToast` / `APopover` / `ATooltip` |
| Form components (`Field`, `TextInput`, `Selector`, …) | form components |

Web actions map to Dart callbacks (`onPressed`, `onChanged`, `onSelectionChange`,
`onToggle`); yielded blocks map to `child` / `children`.

## Component structure

Each component follows the Carbon Flutter port's module layout:

```text
component_name/
  index.dart                  # barrel export
  <component>.props.dart     # args / enums / config
  <component>.styles.dart    # token-resolving style helpers
  <component>.widget.dart    # Flutter widget implementation
```

## Source of truth

- Web implementations: `/home/jkolaka/astryx/packages/core/src/<Component>/`
- Flutter implementations: `lib/src/components/<component>/`
