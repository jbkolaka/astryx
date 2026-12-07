// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'number_input.props.dart';

/// The resolved colors of a NumberInput.
@immutable
class ANumberInputColors {
  /// Creates a color set.
  const ANumberInputColors({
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

/// Resolves the numberinput colors for [variant].
ANumberInputColors aNumberInputColors(
  AstryxThemeData theme,
  ANumberInputVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ANumberInputVariant.neutral => ANumberInputColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ANumberInputVariant.info => ANumberInputColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ANumberInputVariant.success => ANumberInputColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ANumberInputVariant.warning => ANumberInputColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ANumberInputVariant.error => ANumberInputColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
