// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'complex_selector.props.dart';

/// The resolved colors of a ComplexSelector.
@immutable
class AComplexSelectorColors {
  /// Creates a color set.
  const AComplexSelectorColors({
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

/// Resolves the complexselector colors for [variant].
AComplexSelectorColors aComplexSelectorColors(
  AstryxThemeData theme,
  AComplexSelectorVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AComplexSelectorVariant.neutral => AComplexSelectorColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AComplexSelectorVariant.info => AComplexSelectorColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AComplexSelectorVariant.success => AComplexSelectorColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AComplexSelectorVariant.warning => AComplexSelectorColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AComplexSelectorVariant.error => AComplexSelectorColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
