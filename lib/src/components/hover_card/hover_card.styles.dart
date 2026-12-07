// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'hover_card.props.dart';

/// The resolved colors of a HoverCard.
@immutable
class AHoverCardColors {
  /// Creates a color set.
  const AHoverCardColors({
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

/// Resolves the hovercard colors for [variant].
AHoverCardColors aHoverCardColors(
  AstryxThemeData theme,
  AHoverCardVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AHoverCardVariant.neutral => AHoverCardColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AHoverCardVariant.info => AHoverCardColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AHoverCardVariant.success => AHoverCardColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AHoverCardVariant.warning => AHoverCardColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AHoverCardVariant.error => AHoverCardColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
