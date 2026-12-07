// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'toggle_button.props.dart';

/// The resolved colors of a ToggleButton.
@immutable
class AToggleButtonColors {
  /// Creates a color set.
  const AToggleButtonColors({
    required this.background,
    required this.foreground,
    required this.border,
  });

  /// The fill.
  final Color background;

  /// The content color.
  final Color foreground;

  /// The border color.
  final Color border;
}

/// Resolves the togglebutton colors for [variant].
AToggleButtonColors aToggleButtonColors(
  AstryxThemeData theme,
  AToggleButtonVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AToggleButtonVariant.neutral => AToggleButtonColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AToggleButtonVariant.info => AToggleButtonColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AToggleButtonVariant.success => AToggleButtonColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AToggleButtonVariant.warning => AToggleButtonColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AToggleButtonVariant.error => AToggleButtonColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
