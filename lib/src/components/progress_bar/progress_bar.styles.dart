// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'progress_bar.props.dart';

/// The resolved colors of a ProgressBar.
@immutable
class AProgressBarColors {
  /// Creates a color set.
  const AProgressBarColors({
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

/// Resolves the progressbar colors for [variant].
AProgressBarColors aProgressBarColors(
  AstryxThemeData theme,
  AProgressBarVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AProgressBarVariant.neutral => AProgressBarColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AProgressBarVariant.info => AProgressBarColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AProgressBarVariant.success => AProgressBarColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AProgressBarVariant.warning => AProgressBarColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AProgressBarVariant.error => AProgressBarColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
