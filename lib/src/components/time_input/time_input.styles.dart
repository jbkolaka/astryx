// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'time_input.props.dart';

/// The resolved colors of a TimeInput.
@immutable
class ATimeInputColors {
  /// Creates a color set.
  const ATimeInputColors({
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

/// Resolves the timeinput colors for [variant].
ATimeInputColors aTimeInputColors(
  AstryxThemeData theme,
  ATimeInputVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ATimeInputVariant.neutral => ATimeInputColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ATimeInputVariant.info => ATimeInputColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ATimeInputVariant.success => ATimeInputColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ATimeInputVariant.warning => ATimeInputColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ATimeInputVariant.error => ATimeInputColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
