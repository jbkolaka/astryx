// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'date_time_input.props.dart';

/// The resolved colors of a DateTimeInput.
@immutable
class ADateTimeInputColors {
  /// Creates a color set.
  const ADateTimeInputColors({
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

/// Resolves the datetimeinput colors for [variant].
ADateTimeInputColors aDateTimeInputColors(
  AstryxThemeData theme,
  ADateTimeInputVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ADateTimeInputVariant.neutral => ADateTimeInputColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ADateTimeInputVariant.info => ADateTimeInputColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ADateTimeInputVariant.success => ADateTimeInputColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ADateTimeInputVariant.warning => ADateTimeInputColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ADateTimeInputVariant.error => ADateTimeInputColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
