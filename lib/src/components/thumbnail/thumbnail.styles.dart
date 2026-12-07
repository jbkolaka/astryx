// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'thumbnail.props.dart';

/// The resolved colors of a Thumbnail.
@immutable
class AThumbnailColors {
  /// Creates a color set.
  const AThumbnailColors({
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

/// Resolves the thumbnail colors for [variant].
AThumbnailColors aThumbnailColors(
  AstryxThemeData theme,
  AThumbnailVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AThumbnailVariant.neutral => AThumbnailColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AThumbnailVariant.info => AThumbnailColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AThumbnailVariant.success => AThumbnailColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AThumbnailVariant.warning => AThumbnailColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AThumbnailVariant.error => AThumbnailColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
