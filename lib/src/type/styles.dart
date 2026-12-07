// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The modular type ladder Astryx themes derive from `scale.base` and
/// `scale.ratio`.
///
/// The web themes expose CSS `--font-size-*` tokens. Their maintained scale is
/// a modular ladder grown from the body size; Display 1 (`5xl`) is
/// `base * ratio^6` (42px for a 14px base and 1.2 ratio), and `lg` is rounded
/// up from `base * ratio^1.5`, matching the values pinned by the theme tests in
/// `packages/themes/*/src/*.test.ts`.
///
/// Touch/narrow adaptations floor the base size to 16px and re-derive the
/// ratio so Display 1 keeps its desktop size. The Flutter port keeps that rule
/// available through [adaptForCoarsePointer].
@immutable
class AstryxTypeScale {
  /// Creates a scale from a [base] body size (in logical pixels) and a
  /// [ratio] between steps.
  const AstryxTypeScale({required this.base, required this.ratio});

  /// The desktop body size in logical pixels.
  final double base;

  /// The ratio between adjacent ladder steps.
  final double ratio;

  /// The size for an arbitrary [exponent] on the modular ladder.
  double step(double exponent) => base * math.pow(ratio, exponent);

  /// `xs` — two steps below body.
  double get xs => step(-2);

  /// `sm` — one step below body.
  double get sm => step(-1);

  /// The body size.
  double get md => base;

  /// `lg` — one and a half steps above body, rounded up.
  double get lg => (step(1.5)).ceilToDouble();

  /// `xl` — two steps above body.
  double get xl => step(2).roundToDouble();

  /// `2xl` — three steps above body.
  double get xl2 => step(3).roundToDouble();

  /// `3xl` — four steps above body.
  double get xl3 => step(4).roundToDouble();

  /// `4xl` — five steps above body.
  double get xl4 => step(5).roundToDouble();

  /// `5xl` — six steps above body. Astryx calls this Display 1.
  double get xl5 => step(6).roundToDouble();

  /// Applies Astryx's touch + narrow adaptation.
  ///
  /// Floors the body size to 16 logical pixels and re-derives the ratio so
  /// Display 1 keeps its desktop size:
  /// `ratio' = ratio * (base / 16)^(1 / 6)`.
  AstryxTypeScale adaptForCoarsePointer() {
    if (base >= 16) {
      return this;
    }
    return AstryxTypeScale(base: 16, ratio: ratio * math.pow(base / 16, 1 / 6));
  }

  /// Linearly interpolates between two scales.
  static AstryxTypeScale lerp(AstryxTypeScale a, AstryxTypeScale b, double t) {
    return AstryxTypeScale(
      base: _lerpDouble(a.base, b.base, t),
      ratio: _lerpDouble(a.ratio, b.ratio, t),
    );
  }

  /// Returns a copy with the given values replaced.
  AstryxTypeScale copyWith({double? base, double? ratio}) =>
      AstryxTypeScale(base: base ?? this.base, ratio: ratio ?? this.ratio);

  @override
  bool operator ==(Object other) =>
      other is AstryxTypeScale && other.base == base && other.ratio == ratio;

  @override
  int get hashCode => Object.hash(base, ratio);
}

/// A theme's typography configuration and derived [TextStyle]s.
///
/// Mirrors the `typography` block of an Astryx theme definition. The generated
/// theme data supplies the families and scale; component code reads styles
/// such as [display1], [heading3], [body] and [code] instead of raw sizes.
@immutable
class AstryxTypography {
  /// Creates a typography configuration.
  const AstryxTypography({
    required this.scale,
    required this.bodyFamily,
    this.bodyFallbacks = '',
    required this.headingFamily,
    this.headingFallbacks = '',
    this.headingWeights = const <int, FontWeight>{},
    required this.codeFamily,
    this.codeFallbacks = '',
  });

  /// The modular type ladder.
  final AstryxTypeScale scale;

  /// The family used for body text.
  final String bodyFamily;

  /// A CSS-style fallback list for [bodyFamily].
  final String bodyFallbacks;

  /// The family used for headings and display text.
  final String headingFamily;

  /// A CSS-style fallback list for [headingFamily].
  final String headingFallbacks;

  /// Heading-level weight overrides keyed by heading number.
  ///
  /// Astryx themes commonly set levels 3 and 4 to `bold`; other headings use
  /// [headingWeight].
  final Map<int, FontWeight> headingWeights;

  /// The family used for code.
  final String codeFamily;

  /// A CSS-style fallback list for [codeFamily].
  final String codeFallbacks;

  /// The default heading weight.
  FontWeight get headingWeight => FontWeight.w600;

  /// The weight for [level] (1–6).
  FontWeight headingWeightFor(int level) =>
      headingWeights[level] ?? headingWeight;

  /// The font-family fallback list for body text.
  List<String> get bodyFallbackFamilies => _parseFontList(bodyFallbacks);

  /// The font-family fallback list for headings.
  List<String> get headingFallbackFamilies => _parseFontList(headingFallbacks);

  /// The font-family fallback list for code.
  List<String> get codeFallbackFamilies => _parseFontList(codeFallbacks);

  TextStyle _style({
    required double fontSize,
    required FontWeight fontWeight,
    required String family,
    required List<String> fallbacks,
    double height = 1.5,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: family,
      fontFamilyFallback: fallbacks.isEmpty ? null : fallbacks,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  /// Display 1 (`5xl`).
  TextStyle get display1 => _style(
    fontSize: scale.xl5,
    fontWeight: FontWeight.w300,
    family: headingFamily,
    fallbacks: headingFallbackFamilies,
    height: 1.1,
  );

  /// Display 2 (`4xl`).
  TextStyle get display2 => _style(
    fontSize: scale.xl4,
    fontWeight: FontWeight.w300,
    family: headingFamily,
    fallbacks: headingFallbackFamilies,
    height: 1.12,
  );

  /// Display 3 (`3xl`).
  TextStyle get display3 => _style(
    fontSize: scale.xl3,
    fontWeight: FontWeight.w300,
    family: headingFamily,
    fallbacks: headingFallbackFamilies,
    height: 1.15,
  );

  /// Display 4 (`2xl`).
  TextStyle get display4 => _style(
    fontSize: scale.xl2,
    fontWeight: FontWeight.w400,
    family: headingFamily,
    fallbacks: headingFallbackFamilies,
    height: 1.2,
  );

  /// Display 5 (`xl`).
  TextStyle get display5 => _style(
    fontSize: scale.xl,
    fontWeight: FontWeight.w400,
    family: headingFamily,
    fallbacks: headingFallbackFamilies,
    height: 1.2,
  );

  /// Heading 1.
  TextStyle get heading1 => _style(
    fontSize: scale.xl3,
    fontWeight: headingWeightFor(1),
    family: headingFamily,
    fallbacks: headingFallbackFamilies,
    height: 1.2,
  );

  /// Heading 2.
  TextStyle get heading2 => _style(
    fontSize: scale.xl2,
    fontWeight: headingWeightFor(2),
    family: headingFamily,
    fallbacks: headingFallbackFamilies,
    height: 1.25,
  );

  /// Heading 3.
  TextStyle get heading3 => _style(
    fontSize: scale.xl,
    fontWeight: headingWeightFor(3),
    family: headingFamily,
    fallbacks: headingFallbackFamilies,
    height: 1.25,
  );

  /// Heading 4.
  TextStyle get heading4 => _style(
    fontSize: scale.lg,
    fontWeight: headingWeightFor(4),
    family: headingFamily,
    fallbacks: headingFallbackFamilies,
    height: 1.3,
  );

  /// Heading 5.
  TextStyle get heading5 => _style(
    fontSize: scale.step(1),
    fontWeight: headingWeightFor(5),
    family: headingFamily,
    fallbacks: headingFallbackFamilies,
    height: 1.35,
  );

  /// Heading 6.
  TextStyle get heading6 => _style(
    fontSize: scale.md,
    fontWeight: headingWeightFor(6),
    family: headingFamily,
    fallbacks: headingFallbackFamilies,
    height: 1.4,
  );

  /// Body text.
  TextStyle get body => _style(
    fontSize: scale.md,
    fontWeight: FontWeight.w400,
    family: bodyFamily,
    fallbacks: bodyFallbackFamilies,
    height: 1.5,
  );

  /// Larger body text.
  TextStyle get bodyLarge => _style(
    fontSize: scale.step(0.5),
    fontWeight: FontWeight.w400,
    family: bodyFamily,
    fallbacks: bodyFallbackFamilies,
    height: 1.5,
  );

  /// Smaller body text.
  TextStyle get bodySmall => _style(
    fontSize: scale.sm,
    fontWeight: FontWeight.w400,
    family: bodyFamily,
    fallbacks: bodyFallbackFamilies,
    height: 1.45,
  );

  /// Label text.
  TextStyle get label => _style(
    fontSize: scale.sm,
    fontWeight: FontWeight.w600,
    family: bodyFamily,
    fallbacks: bodyFallbackFamilies,
    height: 1.3,
  );

  /// Small label text.
  TextStyle get labelSmall => _style(
    fontSize: scale.xs,
    fontWeight: FontWeight.w600,
    family: bodyFamily,
    fallbacks: bodyFallbackFamilies,
    height: 1.3,
  );

  /// Caption / helper text.
  TextStyle get caption => _style(
    fontSize: scale.xs,
    fontWeight: FontWeight.w400,
    family: bodyFamily,
    fallbacks: bodyFallbackFamilies,
    height: 1.4,
  );

  /// Code text.
  TextStyle get code => _style(
    fontSize: scale.md,
    fontWeight: FontWeight.w400,
    family: codeFamily,
    fallbacks: codeFallbackFamilies,
    height: 1.4,
  );

  /// Returns a copy with the given values replaced.
  AstryxTypography copyWith({
    AstryxTypeScale? scale,
    String? bodyFamily,
    String? bodyFallbacks,
    String? headingFamily,
    String? headingFallbacks,
    Map<int, FontWeight>? headingWeights,
    String? codeFamily,
    String? codeFallbacks,
  }) {
    return AstryxTypography(
      scale: scale ?? this.scale,
      bodyFamily: bodyFamily ?? this.bodyFamily,
      bodyFallbacks: bodyFallbacks ?? this.bodyFallbacks,
      headingFamily: headingFamily ?? this.headingFamily,
      headingFallbacks: headingFallbacks ?? this.headingFallbacks,
      headingWeights: headingWeights ?? this.headingWeights,
      codeFamily: codeFamily ?? this.codeFamily,
      codeFallbacks: codeFallbacks ?? this.codeFallbacks,
    );
  }

  /// Linearly interpolates between two typography configurations.
  ///
  /// Family names and weight maps switch at the midpoint; numeric values are
  /// interpolated so an [AnimatedAstryxTheme] transition stays smooth.
  static AstryxTypography lerp(
    AstryxTypography a,
    AstryxTypography b,
    double t,
  ) {
    return AstryxTypography(
      scale: AstryxTypeScale.lerp(a.scale, b.scale, t),
      bodyFamily: t < 0.5 ? a.bodyFamily : b.bodyFamily,
      bodyFallbacks: t < 0.5 ? a.bodyFallbacks : b.bodyFallbacks,
      headingFamily: t < 0.5 ? a.headingFamily : b.headingFamily,
      headingFallbacks: t < 0.5 ? a.headingFallbacks : b.headingFallbacks,
      headingWeights: t < 0.5 ? a.headingWeights : b.headingWeights,
      codeFamily: t < 0.5 ? a.codeFamily : b.codeFamily,
      codeFallbacks: t < 0.5 ? a.codeFallbacks : b.codeFallbacks,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is AstryxTypography &&
        other.scale == scale &&
        other.bodyFamily == bodyFamily &&
        other.bodyFallbacks == bodyFallbacks &&
        other.headingFamily == headingFamily &&
        other.headingFallbacks == headingFallbacks &&
        _mapEquals(other.headingWeights, headingWeights) &&
        other.codeFamily == codeFamily &&
        other.codeFallbacks == codeFallbacks;
  }

  @override
  int get hashCode => Object.hash(
    scale,
    bodyFamily,
    bodyFallbacks,
    headingFamily,
    headingFallbacks,
    Object.hashAll(
      headingWeights.entries.map((e) => Object.hash(e.key, e.value)),
    ),
    codeFamily,
    codeFallbacks,
  );
}

List<String> _parseFontList(String css) {
  return css
      .split(',')
      .map((family) => family.trim().replaceAll(RegExp(r'''^["']|["']$'''), ''))
      .where((family) => family.isNotEmpty)
      .toList(growable: false);
}

double _lerpDouble(double a, double b, double t) => a + (b - a) * t;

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
