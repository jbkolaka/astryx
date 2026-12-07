// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart' show Brightness;

import 'astryx_theme_data.dart';
import 'butter/butter.dart';
import 'chocolate/chocolate.dart';
import 'gothic/gothic.dart';
import 'matcha/matcha.dart';
import 'neutral/neutral.dart';
import 'stone/stone.dart';
import 'y2k/y2k.dart';

export 'astryx_theme_data.dart';
export 'butter/butter.dart';
export 'chocolate/chocolate.dart';
export 'gothic/gothic.dart';
export 'matcha/matcha.dart';
export 'neutral/neutral.dart';
export 'stone/stone.dart';
export 'y2k/y2k.dart';

/// The seven Astryx themes.
///
/// Each variant carries its light and dark theme data. Gothic is dark-only, so
/// both entries point at the same theme.
enum AstryxThemeVariant {
  /// Butter — soft, warm and rounded.
  butter('Butter', ButterTheme.light, ButterTheme.dark),

  /// Chocolate — earthy browns with a serif display face.
  chocolate('Chocolate', ChocolateTheme.light, ChocolateTheme.dark),

  /// Gothic — a dark-only, atmospheric theme.
  gothic('Gothic', GothicTheme.dark, GothicTheme.dark),

  /// Matcha — green, calm and botanical.
  matcha('Matcha', MatchaTheme.light, MatchaTheme.dark),

  /// Neutral — the restrained default.
  neutral('Neutral', NeutralTheme.light, NeutralTheme.dark),

  /// Stone — cool, muted and architectural.
  stone('Stone', StoneTheme.light, StoneTheme.dark),

  /// Y2K — flat, saturated and optimistic.
  y2k('Y2K', Y2kTheme.light, Y2kTheme.dark);

  const AstryxThemeVariant(this.label, this.light, this.dark);

  /// A human-readable label.
  final String label;

  /// The light theme data.
  final AstryxThemeData light;

  /// The dark theme data.
  final AstryxThemeData dark;

  /// Whether this theme ships distinct light and dark palettes.
  bool get supportsBrightnessVariants => light != dark;

  /// Resolves the theme for [brightness].
  AstryxThemeData resolve(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;

  /// Resolves the theme for a `dark` flag.
  AstryxThemeData resolveDark({bool dark = false}) => dark ? this.dark : light;
}

/// A registry of every built-in Astryx theme.
abstract final class AstryxThemes {
  /// Butter, light variant.
  static const AstryxThemeData butter = ButterTheme.light;

  /// Butter, dark variant.
  static const AstryxThemeData butterDark = ButterTheme.dark;

  /// Chocolate, light variant.
  static const AstryxThemeData chocolate = ChocolateTheme.light;

  /// Chocolate, dark variant.
  static const AstryxThemeData chocolateDark = ChocolateTheme.dark;

  /// Gothic (dark only).
  static const AstryxThemeData gothic = GothicTheme.dark;

  /// Matcha, light variant.
  static const AstryxThemeData matcha = MatchaTheme.light;

  /// Matcha, dark variant.
  static const AstryxThemeData matchaDark = MatchaTheme.dark;

  /// Neutral, light variant.
  static const AstryxThemeData neutral = NeutralTheme.light;

  /// Neutral, dark variant.
  static const AstryxThemeData neutralDark = NeutralTheme.dark;

  /// Stone, light variant.
  static const AstryxThemeData stone = StoneTheme.light;

  /// Stone, dark variant.
  static const AstryxThemeData stoneDark = StoneTheme.dark;

  /// Y2K, light variant.
  static const AstryxThemeData y2k = Y2kTheme.light;

  /// Y2K, dark variant.
  static const AstryxThemeData y2kDark = Y2kTheme.dark;

  /// Whether [brightness] resolves to a dark theme for [variant].
  static bool isDarkOnly(AstryxThemeVariant variant) =>
      !variant.supportsBrightnessVariants;

  /// Resolves [variant] for [brightness].
  static AstryxThemeData of(
    AstryxThemeVariant variant, {
    Brightness brightness = Brightness.light,
  }) => variant.resolve(brightness);

  /// Resolves [variant] for a `dark` flag.
  static AstryxThemeData from(
    AstryxThemeVariant variant, {
    bool dark = false,
  }) => variant.resolveDark(dark: dark);

  /// Looks up a variant by its machine name, e.g. `butter`.
  ///
  /// Falls back to [AstryxThemeVariant.neutral] when [name] is unknown.
  static AstryxThemeVariant variantByName(String name) {
    for (final variant in AstryxThemeVariant.values) {
      if (variant.name == name) {
        return variant;
      }
    }
    return AstryxThemeVariant.neutral;
  }

  /// Every built-in variant, with both brightnesses for the multi-mode themes
  /// and Gothic once (it is dark-only).
  static const List<AstryxThemeData> all = <AstryxThemeData>[
    butter,
    butterDark,
    chocolate,
    chocolateDark,
    gothic,
    matcha,
    matchaDark,
    neutral,
    neutralDark,
    stone,
    stoneDark,
    y2k,
    y2kDark,
  ];
}
