// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'toolbar.props.dart';

/// The resolved colors of a Toolbar.
@immutable
class AToolbarColors {
  /// Creates a color set.
  const AToolbarColors({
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

/// Resolves the toolbar colors for [variant].
AToolbarColors aToolbarColors(AstryxThemeData theme, AToolbarVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    AToolbarVariant.neutral => AToolbarColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AToolbarVariant.info => AToolbarColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AToolbarVariant.success => AToolbarColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AToolbarVariant.warning => AToolbarColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AToolbarVariant.error => AToolbarColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
