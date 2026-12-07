// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'copy.props.dart';

/// The resolved colors of a Copy.
@immutable
class ACopyColors {
  /// Creates a color set.
  const ACopyColors({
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

/// Resolves the copy colors for [variant].
ACopyColors aCopyColors(AstryxThemeData theme, ACopyVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ACopyVariant.neutral => ACopyColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACopyVariant.info => ACopyColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACopyVariant.success => ACopyColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACopyVariant.warning => ACopyColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACopyVariant.error => ACopyColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
