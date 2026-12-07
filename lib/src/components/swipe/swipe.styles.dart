// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'swipe.props.dart';

/// The resolved colors of a Swipe.
@immutable
class ASwipeColors {
  /// Creates a color set.
  const ASwipeColors({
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

/// Resolves the swipe colors for [variant].
ASwipeColors aSwipeColors(AstryxThemeData theme, ASwipeVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ASwipeVariant.neutral => ASwipeColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ASwipeVariant.info => ASwipeColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ASwipeVariant.success => ASwipeColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ASwipeVariant.warning => ASwipeColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ASwipeVariant.error => ASwipeColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
