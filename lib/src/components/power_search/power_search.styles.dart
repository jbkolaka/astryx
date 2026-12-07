// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'power_search.props.dart';

/// The resolved colors of a PowerSearch.
@immutable
class APowerSearchColors {
  /// Creates a color set.
  const APowerSearchColors({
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

/// Resolves the powersearch colors for [variant].
APowerSearchColors aPowerSearchColors(
  AstryxThemeData theme,
  APowerSearchVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    APowerSearchVariant.neutral => APowerSearchColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    APowerSearchVariant.info => APowerSearchColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    APowerSearchVariant.success => APowerSearchColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    APowerSearchVariant.warning => APowerSearchColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    APowerSearchVariant.error => APowerSearchColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
