// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:material_ui/material_ui.dart';

import 'src/themes/astryx_theme.dart';
import 'src/themes/themes.dart';

void main() {
  runApp(const MyApp());
}

/// The Astryx demo app.
///
/// Wraps the Material app in an [AnimatedAstryxTheme] so every widget can
/// resolve semantic tokens with [AstryxTheme.of] while stock Material widgets
/// still receive the bridged [ThemeData].
class MyApp extends StatefulWidget {
  /// Creates the demo app.
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  AstryxThemeVariant _variant = AstryxThemeVariant.neutral;
  Brightness _brightness = Brightness.light;

  Brightness get _effectiveBrightness =>
      _variant.supportsBrightnessVariants ? _brightness : Brightness.dark;

  AstryxThemeData get _theme => _variant.resolve(_effectiveBrightness);

  void _selectVariant(AstryxThemeVariant variant) {
    setState(() => _variant = variant);
  }

  void _toggleBrightness() {
    if (!_variant.supportsBrightnessVariants) {
      return;
    }
    setState(() {
      _brightness = _effectiveBrightness == Brightness.dark
          ? Brightness.light
          : Brightness.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedAstryxTheme(
      data: _theme,
      duration: _theme.motion.medium,
      child: Builder(
        builder: (context) {
          final theme = AstryxTheme.of(context);
          return MaterialApp(
            title: 'Astryx',
            debugShowCheckedModeBanner: false,
            theme: theme.toThemeData(),
            home: MyHomePage(
              title: 'Astryx',
              variant: _variant,
              brightness: _effectiveBrightness,
              onVariantSelected: _selectVariant,
              onBrightnessToggled: _toggleBrightness,
            ),
          );
        },
      ),
    );
  }
}

/// The demo home page.
class MyHomePage extends StatefulWidget {
  /// Creates the home page.
  const MyHomePage({
    super.key,
    required this.title,
    required this.variant,
    required this.brightness,
    required this.onVariantSelected,
    required this.onBrightnessToggled,
  });

  /// The app title.
  final String title;

  /// The active theme variant.
  final AstryxThemeVariant variant;

  /// The active brightness.
  final Brightness brightness;

  /// Called when the user picks another theme.
  final ValueChanged<AstryxThemeVariant> onVariantSelected;

  /// Called when the user flips light/dark.
  final VoidCallback onBrightnessToggled;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() => _counter++);
  }

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final colors = theme.palette;
    final canToggle = widget.variant.supportsBrightnessVariants;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          PopupMenuButton<AstryxThemeVariant>(
            tooltip: 'Change theme',
            initialValue: widget.variant,
            onSelected: widget.onVariantSelected,
            itemBuilder: (context) => [
              for (final variant in AstryxThemeVariant.values)
                PopupMenuItem<AstryxThemeVariant>(
                  value: variant,
                  child: Text(variant.label),
                ),
            ],
            icon: const Icon(Icons.palette_outlined),
          ),
          IconButton(
            tooltip: canToggle ? 'Toggle brightness' : 'Dark-only theme',
            onPressed: canToggle ? widget.onBrightnessToggled : null,
            icon: Icon(
              widget.brightness == Brightness.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: EdgeInsets.all(theme.spacing.s4),
            child: Card(
              child: Padding(
                padding: EdgeInsets.all(theme.spacing.s5),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.variant.label} theme',
                      style: theme.typography.heading3,
                    ),
                    SizedBox(height: theme.spacing.s1),
                    Text(
                      'Semantic tokens from the Astryx design system, bridged '
                      'into Material.',
                      style: theme.typography.body.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                    SizedBox(height: theme.spacing.s4),
                    Text(
                      'You have pushed the button this many times:',
                      style: theme.typography.body,
                    ),
                    SizedBox(height: theme.spacing.s1),
                    Text(
                      '$_counter',
                      style: theme.typography.display5.copyWith(
                        color: colors.accent,
                      ),
                    ),
                    SizedBox(height: theme.spacing.s3),
                    Wrap(
                      spacing: theme.spacing.s2,
                      runSpacing: theme.spacing.s2,
                      children: [
                        FilledButton(
                          onPressed: _incrementCounter,
                          child: const Text('Increment'),
                        ),
                        OutlinedButton(
                          onPressed: () => setState(() => _counter = 0),
                          child: const Text('Reset'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
