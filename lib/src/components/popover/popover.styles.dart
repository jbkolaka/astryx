// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'popover.props.dart';

/// The resolved colors of a Popover.
@immutable
class APopoverColors {
  /// Creates a color set.
  const APopoverColors({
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

/// Resolves the popover colors for [variant].
APopoverColors aPopoverColors(AstryxThemeData theme, APopoverVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    APopoverVariant.neutral => APopoverColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    APopoverVariant.info => APopoverColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    APopoverVariant.success => APopoverColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    APopoverVariant.warning => APopoverColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    APopoverVariant.error => APopoverColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
