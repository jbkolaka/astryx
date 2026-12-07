// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'banner.props.dart';

/// The resolved colors of a Banner.
@immutable
class ABannerColors {
  /// Creates a color set.
  const ABannerColors({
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

/// Resolves the banner colors for [variant].
ABannerColors aBannerColors(AstryxThemeData theme, ABannerVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ABannerVariant.neutral => ABannerColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ABannerVariant.info => ABannerColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ABannerVariant.success => ABannerColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ABannerVariant.warning => ABannerColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ABannerVariant.error => ABannerColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
