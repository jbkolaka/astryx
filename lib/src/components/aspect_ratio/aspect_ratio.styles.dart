// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'aspect_ratio.props.dart';

/// The resolved colors of a AspectRatio.
@immutable
class AAspectRatioColors {
  /// Creates a color set.
  const AAspectRatioColors({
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

/// Resolves the aspectratio colors for [variant].
AAspectRatioColors aAspectRatioColors(
  AstryxThemeData theme,
  AAspectRatioVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AAspectRatioVariant.neutral => AAspectRatioColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AAspectRatioVariant.info => AAspectRatioColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AAspectRatioVariant.success => AAspectRatioColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AAspectRatioVariant.warning => AAspectRatioColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AAspectRatioVariant.error => AAspectRatioColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
