// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'skeleton.props.dart';

/// The resolved colors of a Skeleton.
@immutable
class ASkeletonColors {
  /// Creates a color set.
  const ASkeletonColors({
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

/// Resolves the skeleton colors for [variant].
ASkeletonColors aSkeletonColors(
  AstryxThemeData theme,
  ASkeletonVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ASkeletonVariant.neutral => ASkeletonColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ASkeletonVariant.info => ASkeletonColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ASkeletonVariant.success => ASkeletonColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ASkeletonVariant.warning => ASkeletonColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ASkeletonVariant.error => ASkeletonColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
