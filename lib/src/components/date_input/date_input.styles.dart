// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'date_input.props.dart';

/// The resolved colors of a DateInput.
@immutable
class ADateInputColors {
  /// Creates a color set.
  const ADateInputColors({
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

/// Resolves the dateinput colors for [variant].
ADateInputColors aDateInputColors(
  AstryxThemeData theme,
  ADateInputVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ADateInputVariant.neutral => ADateInputColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ADateInputVariant.info => ADateInputColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ADateInputVariant.success => ADateInputColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ADateInputVariant.warning => ADateInputColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ADateInputVariant.error => ADateInputColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
