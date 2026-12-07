// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// The motion scale shared by every Astryx theme.
///
/// Astryx theme sources declare motion as millisecond values:
///
/// ```ts
/// motion: {fast: 125, medium: 300, slow: 700, ratio: 0.75}
/// ```
///
/// [fast], [medium] and [slow] are the raw durations, and [ratio] is the
/// easing ratio used by the web theme to derive its cubic-bezier curve. The
/// Flutter port exposes the durations as [Duration]s and the easing as a
/// [Cubic] through [easing].
///
/// Mirrors Carbon's `motion/tokens.dart`.
@immutable
class AstryxMotion {
  /// Creates a motion scale.
  const AstryxMotion({
    required this.fast,
    required this.medium,
    required this.slow,
    required this.ratio,
  });

  /// The standard Astryx motion scale (`fast: 125`, `medium: 300`,
  /// `slow: 700`, `ratio: 0.75`).
  static const AstryxMotion standard = AstryxMotion(
    fast: Duration(milliseconds: 125),
    medium: Duration(milliseconds: 300),
    slow: Duration(milliseconds: 700),
    ratio: 0.75,
  );

  /// Short transitions such as hover and focus changes.
  final Duration fast;

  /// Standard transitions such as expansion and page changes.
  final Duration medium;

  /// Long transitions such as large layout choreography.
  final Duration slow;

  /// The easing ratio used to build the theme's cubic-bezier curve.
  final double ratio;

  /// The eased curve derived from [ratio].
  ///
  /// Astryx's web themes use `cubic-bezier(ratio, 0, 1 - ratio, 1)`.
  Cubic get easing => Cubic(ratio, 0, 1 - ratio, 1);

  /// A [Curve] suitable for [AnimatedAstryxTheme].
  Curve get curve => easing;

  /// Returns the duration for [step].
  Duration durationFor(AstryxMotionStep step) => switch (step) {
    AstryxMotionStep.fast => fast,
    AstryxMotionStep.medium => medium,
    AstryxMotionStep.slow => slow,
  };

  /// Returns a copy with the given values replaced.
  AstryxMotion copyWith({
    Duration? fast,
    Duration? medium,
    Duration? slow,
    double? ratio,
  }) {
    return AstryxMotion(
      fast: fast ?? this.fast,
      medium: medium ?? this.medium,
      slow: slow ?? this.slow,
      ratio: ratio ?? this.ratio,
    );
  }

  /// Linearly interpolates between two motion scales.
  static AstryxMotion lerp(AstryxMotion a, AstryxMotion b, double t) {
    return AstryxMotion(
      fast: _lerpDuration(a.fast, b.fast, t),
      medium: _lerpDuration(a.medium, b.medium, t),
      slow: _lerpDuration(a.slow, b.slow, t),
      ratio: a.ratio + (b.ratio - a.ratio) * t,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AstryxMotion &&
      other.fast == fast &&
      other.medium == medium &&
      other.slow == slow &&
      other.ratio == ratio;

  @override
  int get hashCode => Object.hash(fast, medium, slow, ratio);
}

/// Named steps in [AstryxMotion].
enum AstryxMotionStep { fast, medium, slow }

Duration _lerpDuration(Duration a, Duration b, double t) => Duration(
  microseconds: (a.inMicroseconds + (b.inMicroseconds - a.inMicroseconds) * t)
      .round(),
);
