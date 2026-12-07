// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'file_input.props.dart';

/// The resolved colors of a FileInput.
@immutable
class AFileInputColors {
  /// Creates a color set.
  const AFileInputColors({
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

/// Resolves the fileinput colors for [variant].
AFileInputColors aFileInputColors(
  AstryxThemeData theme,
  AFileInputVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AFileInputVariant.neutral => AFileInputColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AFileInputVariant.info => AFileInputColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AFileInputVariant.success => AFileInputColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AFileInputVariant.warning => AFileInputColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AFileInputVariant.error => AFileInputColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
