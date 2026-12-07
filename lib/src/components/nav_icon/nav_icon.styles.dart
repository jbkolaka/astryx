// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'nav_icon.props.dart';

/// The resolved colors of a NavIcon.
@immutable
class ANavIconColors {
  /// Creates a color set.
  const ANavIconColors({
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

/// Resolves the navicon colors for [variant].
ANavIconColors aNavIconColors(AstryxThemeData theme, ANavIconVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ANavIconVariant.neutral => ANavIconColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ANavIconVariant.info => ANavIconColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ANavIconVariant.success => ANavIconColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ANavIconVariant.warning => ANavIconColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ANavIconVariant.error => ANavIconColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
