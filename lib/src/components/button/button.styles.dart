// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../layout/index.dart';
import '../../shared/design_tokens.dart';
import '../../themes/astryx_theme_data.dart';

import 'button.props.dart';

const Color _transparent = Color(0x00000000);

/// The resolved colors for a button state.
@immutable
class AButtonColors {
  /// Creates a color set.
  const AButtonColors({
    required this.background,
    required this.foreground,
    required this.border,
    required this.borderWidth,
  });

  /// The fill.
  final Color background;

  /// The label/icon color.
  final Color foreground;

  /// The border color.
  final Color border;

  /// The border width.
  final double borderWidth;
}

/// Resolves the button colors for [variant] and [state].
AButtonColors aButtonColors(
  AstryxThemeData theme,
  AButtonVariant variant,
  AWidgetState state,
) {
  final palette = theme.palette;
  final disabled = state == AWidgetState.disabled;
  final hovered = state == AWidgetState.hovered;
  final pressed = state == AWidgetState.pressed;

  if (disabled) {
    return AButtonColors(
      background: switch (variant) {
        AButtonVariant.primary ||
        AButtonVariant.secondary ||
        AButtonVariant.tertiary ||
        AButtonVariant.destructive => palette.backgroundMuted,
        AButtonVariant.ghost => palette.overlayHover,
      },
      foreground: palette.textDisabled,
      border: palette.border,
      borderWidth: 1,
    );
  }

  Color stateful(Color base) {
    if (pressed) {
      return Color.alphaBlend(palette.overlayPressed, base);
    }
    if (hovered) {
      return Color.alphaBlend(palette.overlayHover, base);
    }
    return base;
  }

  return switch (variant) {
    AButtonVariant.primary => AButtonColors(
      background: stateful(palette.accent),
      foreground: palette.onAccent,
      border: _transparent,
      borderWidth: 0,
    ),
    AButtonVariant.secondary => AButtonColors(
      background: stateful(palette.backgroundSurface),
      foreground: palette.textPrimary,
      border: palette.borderControl,
      borderWidth: 1,
    ),
    AButtonVariant.tertiary => AButtonColors(
      background: stateful(palette.backgroundMuted),
      foreground: palette.textPrimary,
      border: _transparent,
      borderWidth: 0,
    ),
    AButtonVariant.ghost => AButtonColors(
      background: stateful(palette.overlayHover),
      foreground: palette.textPrimary,
      border: _transparent,
      borderWidth: 0,
    ),
    AButtonVariant.destructive => AButtonColors(
      background: stateful(palette.error),
      foreground: palette.onError,
      border: _transparent,
      borderWidth: 0,
    ),
  };
}

/// The height of a button.
double aButtonHeight(AButtonSize size) => switch (size) {
  AButtonSize.sm => 32,
  AButtonSize.md => 40,
  AButtonSize.lg => 48,
};

/// The horizontal padding of a button.
double aButtonPadding(AButtonSize size) => switch (size) {
  AButtonSize.sm => 10,
  AButtonSize.md => 14,
  AButtonSize.lg => 18,
};

/// The label size of a button.
double aButtonLabelSize(AButtonSize size) => switch (size) {
  AButtonSize.sm => 13,
  AButtonSize.md => 14,
  AButtonSize.lg => 15,
};

/// The gap between a button's icon and label.
double aButtonGap(AstryxThemeData theme) => theme.spacing.s2;

/// The disabled opacity.
const double aButtonDisabledOpacity = disabledOpacity;

/// Unused size re-export kept for parity with the layout module.
const double buttonMinTouchTarget = sizeMd;
