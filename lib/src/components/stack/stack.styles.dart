// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'stack.props.dart';

/// The resolved colors of a Stack.
@immutable
class AStackColors {
  /// Creates a color set.
  const AStackColors({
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

/// Resolves the stack colors for [variant].
AStackColors aStackColors(AstryxThemeData theme, AStackVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    AStackVariant.neutral => AStackColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AStackVariant.info => AStackColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AStackVariant.success => AStackColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AStackVariant.warning => AStackColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AStackVariant.error => AStackColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
