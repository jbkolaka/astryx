// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'indicator.props.dart';

/// The resolved colors of a Indicator.
@immutable
class AIndicatorColors {
  /// Creates a color set.
  const AIndicatorColors({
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

/// Resolves the indicator colors for [variant].
AIndicatorColors aIndicatorColors(
  AstryxThemeData theme,
  AIndicatorVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AIndicatorVariant.neutral => AIndicatorColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AIndicatorVariant.info => AIndicatorColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AIndicatorVariant.success => AIndicatorColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AIndicatorVariant.warning => AIndicatorColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AIndicatorVariant.error => AIndicatorColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
