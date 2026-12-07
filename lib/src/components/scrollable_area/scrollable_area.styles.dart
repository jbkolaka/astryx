// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'scrollable_area.props.dart';

/// The resolved colors of a ScrollableArea.
@immutable
class AScrollableAreaColors {
  /// Creates a color set.
  const AScrollableAreaColors({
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

/// Resolves the scrollablearea colors for [variant].
AScrollableAreaColors aScrollableAreaColors(
  AstryxThemeData theme,
  AScrollableAreaVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AScrollableAreaVariant.neutral => AScrollableAreaColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AScrollableAreaVariant.info => AScrollableAreaColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AScrollableAreaVariant.success => AScrollableAreaColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AScrollableAreaVariant.warning => AScrollableAreaColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AScrollableAreaVariant.error => AScrollableAreaColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
