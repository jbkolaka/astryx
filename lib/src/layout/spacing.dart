// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// The spacing scale used by Astryx layout and component padding.
///
/// Astryx declares a fractional spacing ladder (`--spacing-0-5` …
/// `--spacing-12`) for the themes that opt into it, expressed as multiples of a
/// base unit. The Flutter port keeps the unit and derives every step, so a
/// theme only has to record one number.
///
/// Mirrors Carbon's `layout/spacing.dart`.
@immutable
class AstryxSpacing {
  /// Creates a spacing scale from a base [unit] in logical pixels.
  const AstryxSpacing({this.unit = 6});

  /// The value of `spacing-1` in logical pixels. Astryx's default is `6`.
  final double unit;

  /// Resolves an arbitrary step of the ladder, e.g. `spacing[1.5]`.
  double operator [](num step) => unit * step;

  /// `spacing-0.5`
  double get s05 => this[0.5];

  /// `spacing-1`
  double get s1 => this[1];

  /// `spacing-1.5`
  double get s15 => this[1.5];

  /// `spacing-2`
  double get s2 => this[2];

  /// `spacing-3`
  double get s3 => this[3];

  /// `spacing-4`
  double get s4 => this[4];

  /// `spacing-5`
  double get s5 => this[5];

  /// `spacing-6`
  double get s6 => this[6];

  /// `spacing-7`
  double get s7 => this[7];

  /// `spacing-8`
  double get s8 => this[8];

  /// `spacing-9`
  double get s9 => this[9];

  /// `spacing-10`
  double get s10 => this[10];

  /// `spacing-11`
  double get s11 => this[11];

  /// `spacing-12`
  double get s12 => this[12];

  /// Returns a copy with the given unit replaced.
  AstryxSpacing copyWith({double? unit}) =>
      AstryxSpacing(unit: unit ?? this.unit);

  /// Linearly interpolates between two spacing scales.
  static AstryxSpacing lerp(AstryxSpacing a, AstryxSpacing b, double t) =>
      AstryxSpacing(unit: a.unit + (b.unit - a.unit) * t);

  @override
  bool operator ==(Object other) =>
      other is AstryxSpacing && other.unit == unit;

  @override
  int get hashCode => unit.hashCode;
}
