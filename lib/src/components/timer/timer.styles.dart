// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'timer.props.dart';

/// The resolved colors of a Timer.
@immutable
class ATimerColors {
  /// Creates a color set.
  const ATimerColors({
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

/// Resolves the timer colors for [variant].
ATimerColors aTimerColors(AstryxThemeData theme, ATimerVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ATimerVariant.neutral => ATimerColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ATimerVariant.info => ATimerColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ATimerVariant.success => ATimerColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ATimerVariant.warning => ATimerColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ATimerVariant.error => ATimerColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
