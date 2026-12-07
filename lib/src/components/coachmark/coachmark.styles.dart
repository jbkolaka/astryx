// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'coachmark.props.dart';

/// The resolved colors of a Coachmark.
@immutable
class ACoachmarkColors {
  /// Creates a color set.
  const ACoachmarkColors({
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

/// Resolves the coachmark colors for [variant].
ACoachmarkColors aCoachmarkColors(
  AstryxThemeData theme,
  ACoachmarkVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ACoachmarkVariant.neutral => ACoachmarkColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACoachmarkVariant.info => ACoachmarkColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACoachmarkVariant.success => ACoachmarkColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACoachmarkVariant.warning => ACoachmarkColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACoachmarkVariant.error => ACoachmarkColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
