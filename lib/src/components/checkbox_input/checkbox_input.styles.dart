// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'checkbox_input.props.dart';

/// The resolved colors of a CheckboxInput.
@immutable
class ACheckboxInputColors {
  /// Creates a color set.
  const ACheckboxInputColors({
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

/// Resolves the checkboxinput colors for [variant].
ACheckboxInputColors aCheckboxInputColors(
  AstryxThemeData theme,
  ACheckboxInputVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ACheckboxInputVariant.neutral => ACheckboxInputColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACheckboxInputVariant.info => ACheckboxInputColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACheckboxInputVariant.success => ACheckboxInputColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACheckboxInputVariant.warning => ACheckboxInputColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACheckboxInputVariant.error => ACheckboxInputColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
