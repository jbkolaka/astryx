# Testing

## Design system

The Flutter design system is covered by unit/widget tests that run with the
standard Flutter toolchain:

```sh
flutter test
```

Current coverage includes:

- Theme registry: all seven variants resolve complete palettes
- Token values: parity with the web theme sources (`tool/theme-tokens.json`)
- Material bridge: semantic tokens map onto the Material color scheme
- Layers: body / card / popover surface resolution
- Provider: `AstryxTheme` inherited widget lookup

## Components

Component tests follow the same pattern: wrap widgets in an
`AnimatedAstryxTheme` / `AstryxTheme` and assert on token-derived output.

```dart
testWidgets('AButton renders the primary variant', (tester) async {
  await tester.pumpWidget(
    AnimatedAstryxTheme(
      data: AstryxThemes.neutral,
      child: const MaterialApp(home: Scaffold(body: AButton(label: 'Save'))),
    ),
  );
  expect(find.byType(AButton), findsOneWidget);
});
```

## Tooling

- Theme tokens: `node tool/extract-theme-tokens.mjs` → `tool/theme-tokens.json`
- Theme generation: `python3 tool/generate_flutter_themes.py`
- Component scaffolds: `python3 tool/generate_components.py`
