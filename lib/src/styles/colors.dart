// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// Base color helpers shared by every Astryx theme.
///
/// Astryx themes are authored in `packages/themes/<theme>/src/<theme>Theme.ts`
/// as semantic CSS custom properties (`--color-*`). The Flutter port resolves
/// those token values into [Color]s in [AstryxThemeData]; this file owns the
/// small amount of palette plumbing the generated themes share.
///
/// Mirrors Carbon's `styles/colors.dart`: raw palette values live here,
/// semantic theme tokens live in `theme/astryx_theme_data.dart`.
abstract final class AstryxColors {
  /// Fully transparent.
  static const Color transparent = Color(0x00000000);

  /// Opaque black.
  static const Color black = Color(0xFF000000);

  /// Opaque white.
  static const Color white = Color(0xFFFFFFFF);

  /// Parses a CSS color literal as emitted by an Astryx theme source.
  ///
  /// Supports `#RGB`, `#RGBA`, `#RRGGBB`, `#RRGGBBAA`, `transparent`, `black`,
  /// and `white`. The eight-digit form is CSS `#RRGGBBAA`; Flutter's [Color]
  /// uses `0xAARRGGBB`, so the channels are reordered.
  ///
  /// Throws a [FormatException] when [value] cannot be parsed.
  static Color parse(String value) {
    final color = tryParse(value);
    if (color == null) {
      throw FormatException('Unsupported Astryx color: "$value"');
    }
    return color;
  }

  /// Parses [value], returning `null` when it is not a supported literal.
  static Color? tryParse(String value) {
    var input = value.trim();
    if (input.isEmpty) {
      return null;
    }
    switch (input.toLowerCase()) {
      case 'transparent':
        return transparent;
      case 'black':
        return black;
      case 'white':
        return white;
    }
    if (!input.startsWith('#')) {
      return null;
    }
    input = input.substring(1);
    if (input.length == 3 || input.length == 4) {
      input = input.split('').map((char) => '$char$char').join();
    }
    if (input.length == 6) {
      input = '${input}FF';
    }
    if (input.length != 8) {
      return null;
    }
    final rgba = int.tryParse(input, radix: 16);
    if (rgba == null) {
      return null;
    }
    final r = (rgba >> 24) & 0xFF;
    final g = (rgba >> 16) & 0xFF;
    final b = (rgba >> 8) & 0xFF;
    final a = rgba & 0xFF;
    return Color.fromARGB(a, r, g, b);
  }

  /// Returns [color] with its alpha channel replaced by [opacity].
  static Color alpha(Color color, double opacity) =>
      color.withValues(alpha: opacity.clamp(0, 1).toDouble());

  /// Serializes [color] as a CSS `#RRGGBBAA` literal.
  static String toCssHex(Color color) {
    final argb = color.toARGB32();
    final a = (argb >> 24) & 0xFF;
    final r = (argb >> 16) & 0xFF;
    final g = (argb >> 8) & 0xFF;
    final b = argb & 0xFF;
    String hex(int channel) => channel.toRadixString(16).padLeft(2, '0');
    return '#${hex(r)}${hex(g)}${hex(b)}${hex(a)}'.toUpperCase();
  }
}

/// A named light/dark color ramp such as Astryx's `neutral` or `blue` family.
///
/// Astryx palette stops run from 0 (darkest) to 100 (lightest) and are indexed
/// by integer. Themes reference individual stops from their token map; the
/// resolved semantic values are exposed by [AstryxThemeData].
@immutable
class AstryxColorRamp {
  /// Creates a ramp with explicit [light] and [dark] stop maps.
  const AstryxColorRamp({required this.light, required this.dark});

  /// Stops used when the active theme draws light mode.
  final Map<int, Color> light;

  /// Stops used when the active theme draws dark mode.
  final Map<int, Color> dark;

  /// Resolves [stop] for [brightness].
  ///
  /// Throws a [RangeError] when the ramp does not define the stop.
  Color resolve(Brightness brightness, int stop) {
    final stops = brightness == Brightness.dark ? dark : light;
    final color = stops[stop];
    if (color == null) {
      throw RangeError('Astryx color ramp has no stop $stop for $brightness');
    }
    return color;
  }

  /// Returns a copy with the given stops replaced.
  AstryxColorRamp copyWith({Map<int, Color>? light, Map<int, Color>? dark}) {
    return AstryxColorRamp(light: light ?? this.light, dark: dark ?? this.dark);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is AstryxColorRamp &&
        _mapEquals(light, other.light) &&
        _mapEquals(dark, other.dark);
  }

  @override
  int get hashCode => Object.hash(
    Object.hashAll(
      light.entries.map((entry) => Object.hash(entry.key, entry.value)),
    ),
    Object.hashAll(
      dark.entries.map((entry) => Object.hash(entry.key, entry.value)),
    ),
  );
}

bool _mapEquals<K, V>(Map<K, V> a, Map<K, V> b) {
  if (identical(a, b)) {
    return true;
  }
  if (a.length != b.length) {
    return false;
  }
  for (final entry in a.entries) {
    if (!b.containsKey(entry.key) || b[entry.key] != entry.value) {
      return false;
    }
  }
  return true;
}
