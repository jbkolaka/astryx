// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:material_ui/material_ui.dart';

import 'themes.dart';

/// A controller for the active Astryx theme.
///
/// Mirrors Carbon's `AppThemeController`: widgets can listen to the notifier
/// and rebuild when the user switches variants or brightness.
class AstryxThemeController extends ValueNotifier<AstryxThemeData> {
  /// Creates a controller for [variant] and [brightness].
  AstryxThemeController({
    AstryxThemeVariant variant = AstryxThemeVariant.neutral,
    Brightness brightness = Brightness.light,
  }) : _variant = variant,
       _brightness = brightness,
       super(variant.resolve(brightness));

  AstryxThemeVariant _variant;
  Brightness _brightness;

  /// The active variant.
  AstryxThemeVariant get variant => _variant;

  /// The requested brightness. Dark-only themes always resolve dark.
  Brightness get brightness => _brightness;

  /// The effective brightness after dark-only themes are considered.
  Brightness get effectiveBrightness =>
      _variant.supportsBrightnessVariants ? _brightness : Brightness.dark;

  /// Switches to [variant].
  void setVariant(AstryxThemeVariant variant) {
    if (_variant == variant) {
      return;
    }
    _variant = variant;
    value = variant.resolve(effectiveBrightness);
  }

  /// Switches to [brightness], ignored by dark-only themes.
  void setBrightness(Brightness brightness) {
    _brightness = brightness;
    value = _variant.resolve(effectiveBrightness);
  }

  /// Flips light/dark, ignored by dark-only themes.
  void toggleBrightness() {
    if (!_variant.supportsBrightnessVariants) {
      return;
    }
    setBrightness(
      effectiveBrightness == Brightness.dark
          ? Brightness.light
          : Brightness.dark,
    );
  }
}

/// Bridges Astryx themes into Flutter's Material [ThemeData].
///
/// Mirrors Carbon's `AppTheme`: a small facade over the token registry so app
/// code does not have to know how the Material bridge is built.
abstract final class AstryxAppTheme {
  /// Resolves the tokens for [variant] and [brightness].
  static AstryxThemeData tokensFor(
    AstryxThemeVariant variant, {
    Brightness brightness = Brightness.light,
  }) => variant.resolve(brightness);

  /// Builds Material [ThemeData] for [variant] and [brightness].
  static ThemeData buildThemeData(
    AstryxThemeVariant variant, {
    Brightness brightness = Brightness.light,
  }) => variant.resolve(brightness).toThemeData();

  /// Builds Material [ThemeData] from an explicit [data] value.
  static ThemeData themeData(AstryxThemeData data) => data.toThemeData();
}
