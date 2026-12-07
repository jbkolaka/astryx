// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// A single Astryx shadow.
///
/// Flutter's [BoxShadow] has no inset mode, but Astryx theme sources use CSS
/// `inset` shadows for focus and validation rings. [AstryxShadow] keeps the
/// `inset` flag so consumers can render the ring as a border while still using
/// ordinary [BoxShadow]s for elevation via [toBoxShadow].
@immutable
class AstryxShadow {
  /// Creates a shadow.
  const AstryxShadow({
    required this.color,
    this.offset = Offset.zero,
    this.blurRadius = 0,
    this.spreadRadius = 0,
    this.inset = false,
  });

  /// The shadow color, including alpha.
  final Color color;

  /// The shadow offset.
  final Offset offset;

  /// The blur radius in logical pixels.
  final double blurRadius;

  /// The spread radius in logical pixels.
  final double spreadRadius;

  /// Whether the shadow is painted inside the shape.
  final bool inset;

  /// Converts this to a Flutter [BoxShadow].
  ///
  /// The `inset` flag is dropped because [BoxShadow] cannot represent it; use
  /// [inset] to decide whether to draw a border instead.
  BoxShadow toBoxShadow() => BoxShadow(
    color: color,
    offset: offset,
    blurRadius: blurRadius,
    spreadRadius: spreadRadius,
  );

  /// Linearly interpolates between two shadows.
  static AstryxShadow lerp(AstryxShadow a, AstryxShadow b, double t) {
    return AstryxShadow(
      color: Color.lerp(a.color, b.color, t)!,
      offset: Offset.lerp(a.offset, b.offset, t)!,
      blurRadius: _lerpDouble(a.blurRadius, b.blurRadius, t),
      spreadRadius: _lerpDouble(a.spreadRadius, b.spreadRadius, t),
      inset: t < 0.5 ? a.inset : b.inset,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AstryxShadow &&
      other.color == color &&
      other.offset == offset &&
      other.blurRadius == blurRadius &&
      other.spreadRadius == spreadRadius &&
      other.inset == inset;

  @override
  int get hashCode =>
      Object.hash(color, offset, blurRadius, spreadRadius, inset);
}

/// The elevation and state-ring shadows shared by every Astryx theme.
///
/// Astryx theme sources declare shadows as CSS `box-shadow` lists. The Flutter
/// port resolves them per brightness into lists of [AstryxShadow]s, which keep
/// the CSS `inset` distinction and can be converted to [BoxShadow]s.
///
/// Mirrors Carbon's `styles/shadows.dart`.
@immutable
class AstryxShadows {
  /// Creates a shadow scale.
  const AstryxShadows({
    required this.low,
    required this.medium,
    required this.high,
    required this.insetHover,
    required this.insetSelected,
    required this.insetSuccess,
    required this.insetWarning,
    required this.insetError,
  });

  /// Resting elevation for cards and popovers.
  final List<AstryxShadow> low;

  /// Elevated surfaces such as menus and dialogs.
  final List<AstryxShadow> medium;

  /// Highest transient surfaces such as tooltips and modals.
  final List<AstryxShadow> high;

  /// Focus ring drawn on hover.
  final List<AstryxShadow> insetHover;

  /// Focus ring drawn on selection.
  final List<AstryxShadow> insetSelected;

  /// Validation ring for success.
  final List<AstryxShadow> insetSuccess;

  /// Validation ring for warnings.
  final List<AstryxShadow> insetWarning;

  /// Validation ring for errors.
  final List<AstryxShadow> insetError;

  /// The outer [BoxShadow]s for [low] elevation.
  List<BoxShadow> get lowElevation => _outer(low);

  /// The outer [BoxShadow]s for [medium] elevation.
  List<BoxShadow> get mediumElevation => _outer(medium);

  /// The outer [BoxShadow]s for [high] elevation.
  List<BoxShadow> get highElevation => _outer(high);

  /// Converts the non-inset shadows in [shadows] to [BoxShadow]s.
  static List<BoxShadow> _outer(List<AstryxShadow> shadows) => <BoxShadow>[
    for (final shadow in shadows)
      if (!shadow.inset) shadow.toBoxShadow(),
  ];

  /// Returns a copy with the given values replaced.
  AstryxShadows copyWith({
    List<AstryxShadow>? low,
    List<AstryxShadow>? medium,
    List<AstryxShadow>? high,
    List<AstryxShadow>? insetHover,
    List<AstryxShadow>? insetSelected,
    List<AstryxShadow>? insetSuccess,
    List<AstryxShadow>? insetWarning,
    List<AstryxShadow>? insetError,
  }) {
    return AstryxShadows(
      low: low ?? this.low,
      medium: medium ?? this.medium,
      high: high ?? this.high,
      insetHover: insetHover ?? this.insetHover,
      insetSelected: insetSelected ?? this.insetSelected,
      insetSuccess: insetSuccess ?? this.insetSuccess,
      insetWarning: insetWarning ?? this.insetWarning,
      insetError: insetError ?? this.insetError,
    );
  }

  /// Linearly interpolates between two shadow scales.
  static AstryxShadows lerp(AstryxShadows a, AstryxShadows b, double t) {
    return AstryxShadows(
      low: _lerpShadows(a.low, b.low, t),
      medium: _lerpShadows(a.medium, b.medium, t),
      high: _lerpShadows(a.high, b.high, t),
      insetHover: _lerpShadows(a.insetHover, b.insetHover, t),
      insetSelected: _lerpShadows(a.insetSelected, b.insetSelected, t),
      insetSuccess: _lerpShadows(a.insetSuccess, b.insetSuccess, t),
      insetWarning: _lerpShadows(a.insetWarning, b.insetWarning, t),
      insetError: _lerpShadows(a.insetError, b.insetError, t),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AstryxShadows &&
      listEquals(other.low, low) &&
      listEquals(other.medium, medium) &&
      listEquals(other.high, high) &&
      listEquals(other.insetHover, insetHover) &&
      listEquals(other.insetSelected, insetSelected) &&
      listEquals(other.insetSuccess, insetSuccess) &&
      listEquals(other.insetWarning, insetWarning) &&
      listEquals(other.insetError, insetError);

  @override
  int get hashCode => Object.hash(
    Object.hashAll(low),
    Object.hashAll(medium),
    Object.hashAll(high),
    Object.hashAll(insetHover),
    Object.hashAll(insetSelected),
    Object.hashAll(insetSuccess),
    Object.hashAll(insetWarning),
    Object.hashAll(insetError),
  );
}

List<AstryxShadow> _lerpShadows(
  List<AstryxShadow> a,
  List<AstryxShadow> b,
  double t,
) {
  final length = a.length > b.length ? a.length : b.length;
  return <AstryxShadow>[
    for (var i = 0; i < length; i++)
      if (i < a.length && i < b.length)
        AstryxShadow.lerp(a[i], b[i], t)
      else if (i < a.length)
        a[i]
      else
        b[i],
  ];
}

double _lerpDouble(double a, double b, double t) => a + (b - a) * t;
