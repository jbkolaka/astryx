// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'text_input.props.dart';

/// The resolved colors of a TextInput.
@immutable
class ATextInputColors {
  /// Creates a color set.
  const ATextInputColors({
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

/// Resolves the textinput colors for [variant].
ATextInputColors aTextInputColors(
  AstryxThemeData theme,
  ATextInputVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ATextInputVariant.neutral => ATextInputColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ATextInputVariant.info => ATextInputColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ATextInputVariant.success => ATextInputColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ATextInputVariant.warning => ATextInputColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ATextInputVariant.error => ATextInputColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
