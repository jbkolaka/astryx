// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'badge.props.dart';

/// The resolved colors of a badge.
@immutable
class ABadgeColors {
  /// Creates a badge color set.
  const ABadgeColors({required this.background, required this.foreground});

  /// The fill.
  final Color background;

  /// The text/icon color.
  final Color foreground;
}

/// Resolves the badge colors for [variant].
ABadgeColors aBadgeColors(AstryxThemeData theme, ABadgeVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ABadgeVariant.neutral => ABadgeColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
    ),
    ABadgeVariant.info => ABadgeColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
    ),
    ABadgeVariant.success => ABadgeColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
    ),
    ABadgeVariant.warning => ABadgeColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
    ),
    ABadgeVariant.error => ABadgeColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
    ),
    ABadgeVariant.blue => ABadgeColors(
      background: palette.backgroundBlue,
      foreground: palette.onLight,
    ),
    ABadgeVariant.cyan => ABadgeColors(
      background: palette.backgroundCyan,
      foreground: palette.onLight,
    ),
    ABadgeVariant.green => ABadgeColors(
      background: palette.backgroundGreen,
      foreground: palette.onLight,
    ),
    ABadgeVariant.orange => ABadgeColors(
      background: palette.backgroundOrange,
      foreground: palette.onLight,
    ),
    ABadgeVariant.pink => ABadgeColors(
      background: palette.backgroundPink,
      foreground: palette.onLight,
    ),
    ABadgeVariant.purple => ABadgeColors(
      background: palette.backgroundPurple,
      foreground: palette.onLight,
    ),
    ABadgeVariant.red => ABadgeColors(
      background: palette.backgroundRed,
      foreground: palette.onLight,
    ),
    ABadgeVariant.teal => ABadgeColors(
      background: palette.backgroundTeal,
      foreground: palette.onLight,
    ),
    ABadgeVariant.yellow => ABadgeColors(
      background: palette.backgroundYellow,
      foreground: palette.onLight,
    ),
  };
}
