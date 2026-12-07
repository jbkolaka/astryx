// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'status_dot.props.dart';

/// The resolved colors of a StatusDot.
@immutable
class AStatusDotColors {
  /// Creates a color set.
  const AStatusDotColors({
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

/// Resolves the statusdot colors for [variant].
AStatusDotColors aStatusDotColors(
  AstryxThemeData theme,
  AStatusDotVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AStatusDotVariant.neutral => AStatusDotColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AStatusDotVariant.info => AStatusDotColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AStatusDotVariant.success => AStatusDotColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AStatusDotVariant.warning => AStatusDotColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AStatusDotVariant.error => AStatusDotColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
