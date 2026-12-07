// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'copy_button.props.dart';

/// The resolved colors of a CopyButton.
@immutable
class ACopyButtonColors {
  /// Creates a color set.
  const ACopyButtonColors({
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

/// Resolves the copybutton colors for [variant].
ACopyButtonColors aCopyButtonColors(
  AstryxThemeData theme,
  ACopyButtonVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ACopyButtonVariant.neutral => ACopyButtonColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACopyButtonVariant.info => ACopyButtonColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACopyButtonVariant.success => ACopyButtonColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACopyButtonVariant.warning => ACopyButtonColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACopyButtonVariant.error => ACopyButtonColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
