// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'selector.props.dart';

/// The resolved colors of a Selector.
@immutable
class ASelectorColors {
  /// Creates a color set.
  const ASelectorColors({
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

/// Resolves the selector colors for [variant].
ASelectorColors aSelectorColors(
  AstryxThemeData theme,
  ASelectorVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ASelectorVariant.neutral => ASelectorColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ASelectorVariant.info => ASelectorColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ASelectorVariant.success => ASelectorColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ASelectorVariant.warning => ASelectorColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ASelectorVariant.error => ASelectorColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
