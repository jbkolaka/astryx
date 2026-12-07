// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'drawer.props.dart';

/// The resolved colors of a Drawer.
@immutable
class ADrawerColors {
  /// Creates a color set.
  const ADrawerColors({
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

/// Resolves the drawer colors for [variant].
ADrawerColors aDrawerColors(AstryxThemeData theme, ADrawerVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ADrawerVariant.neutral => ADrawerColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ADrawerVariant.info => ADrawerColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ADrawerVariant.success => ADrawerColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ADrawerVariant.warning => ADrawerColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ADrawerVariant.error => ADrawerColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
