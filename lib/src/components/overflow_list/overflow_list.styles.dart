// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'overflow_list.props.dart';

/// The resolved colors of a OverflowList.
@immutable
class AOverflowListColors {
  /// Creates a color set.
  const AOverflowListColors({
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

/// Resolves the overflowlist colors for [variant].
AOverflowListColors aOverflowListColors(
  AstryxThemeData theme,
  AOverflowListVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AOverflowListVariant.neutral => AOverflowListColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AOverflowListVariant.info => AOverflowListColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AOverflowListVariant.success => AOverflowListColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AOverflowListVariant.warning => AOverflowListColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AOverflowListVariant.error => AOverflowListColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
