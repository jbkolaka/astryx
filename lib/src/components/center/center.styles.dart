// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'center.props.dart';

/// The resolved colors of a Center.
@immutable
class ACenterColors {
  /// Creates a color set.
  const ACenterColors({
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

/// Resolves the center colors for [variant].
ACenterColors aCenterColors(AstryxThemeData theme, ACenterVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ACenterVariant.neutral => ACenterColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACenterVariant.info => ACenterColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACenterVariant.success => ACenterColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACenterVariant.warning => ACenterColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACenterVariant.error => ACenterColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
