// Copyright (c) Meta Platforms, Inc. and affiliates.

/// Astryx shared helpers used by every component.
library;

import 'package:flutter/widgets.dart';

import '../styles/colors.dart';

/// Interaction states shared by Astryx controls.
enum AWidgetState { enabled, hovered, focused, pressed, selected, disabled }

/// The opacity used for disabled controls.
const double disabledOpacity = 0.5;

/// Shared Astryx color helpers.
abstract final class AColors {
  /// Fully transparent.
  static const Color transparent = AstryxColors.transparent;

  /// Opaque black.
  static const Color black = AstryxColors.black;

  /// Opaque white.
  static const Color white = AstryxColors.white;

  /// Parses a CSS color literal.
  static Color parse(String value) => AstryxColors.parse(value);

  /// Applies an opacity to [color].
  static Color alpha(Color color, double opacity) =>
      AstryxColors.alpha(color, opacity);
}

/// Shared Astryx font helpers.
abstract final class AFonts {
  /// The default body family.
  static const String body = 'Outfit';

  /// The default heading family.
  static const String heading = 'Fraunces';

  /// The default code family.
  static const String code = 'JetBrains Mono';
}

/// A categorical chart palette resolved from the active theme.
const List<String> chartTokenNames = <String>[
  'background-blue',
  'background-cyan',
  'background-green',
  'background-orange',
  'background-pink',
  'background-purple',
  'background-red',
  'background-teal',
  'background-yellow',
];

/// The semantic state for a control, derived from its flags.
AWidgetState resolveWidgetState({
  required bool enabled,
  bool hovered = false,
  bool focused = false,
  bool pressed = false,
  bool selected = false,
}) {
  if (!enabled) {
    return AWidgetState.disabled;
  }
  if (pressed) {
    return AWidgetState.pressed;
  }
  if (focused) {
    return AWidgetState.focused;
  }
  if (hovered) {
    return AWidgetState.hovered;
  }
  if (selected) {
    return AWidgetState.selected;
  }
  return AWidgetState.enabled;
}

/// Whether a state should be painted as disabled.
bool isDisabledState(AWidgetState state) => state == AWidgetState.disabled;
