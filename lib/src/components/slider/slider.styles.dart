// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'slider.props.dart';

/// The resolved colors of a Slider.
@immutable
class ASliderColors {
  /// Creates a color set.
  const ASliderColors({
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

/// Resolves the slider colors for [variant].
ASliderColors aSliderColors(AstryxThemeData theme, ASliderVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ASliderVariant.neutral => ASliderColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ASliderVariant.info => ASliderColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ASliderVariant.success => ASliderColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ASliderVariant.warning => ASliderColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ASliderVariant.error => ASliderColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
