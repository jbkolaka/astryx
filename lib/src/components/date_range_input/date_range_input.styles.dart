// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'date_range_input.props.dart';

/// The resolved colors of a DateRangeInput.
@immutable
class ADateRangeInputColors {
  /// Creates a color set.
  const ADateRangeInputColors({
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

/// Resolves the daterangeinput colors for [variant].
ADateRangeInputColors aDateRangeInputColors(
  AstryxThemeData theme,
  ADateRangeInputVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ADateRangeInputVariant.neutral => ADateRangeInputColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ADateRangeInputVariant.info => ADateRangeInputColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ADateRangeInputVariant.success => ADateRangeInputColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ADateRangeInputVariant.warning => ADateRangeInputColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ADateRangeInputVariant.error => ADateRangeInputColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
