// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'stepper.props.dart';

/// The resolved colors of a Stepper.
@immutable
class AStepperColors {
  /// Creates a color set.
  const AStepperColors({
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

/// Resolves the stepper colors for [variant].
AStepperColors aStepperColors(AstryxThemeData theme, AStepperVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    AStepperVariant.neutral => AStepperColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AStepperVariant.info => AStepperColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AStepperVariant.success => AStepperColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AStepperVariant.warning => AStepperColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AStepperVariant.error => AStepperColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
