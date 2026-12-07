// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'multi_selector.props.dart';

/// The resolved colors of a MultiSelector.
@immutable
class AMultiSelectorColors {
  /// Creates a color set.
  const AMultiSelectorColors({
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

/// Resolves the multiselector colors for [variant].
AMultiSelectorColors aMultiSelectorColors(
  AstryxThemeData theme,
  AMultiSelectorVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AMultiSelectorVariant.neutral => AMultiSelectorColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AMultiSelectorVariant.info => AMultiSelectorColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AMultiSelectorVariant.success => AMultiSelectorColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AMultiSelectorVariant.warning => AMultiSelectorColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AMultiSelectorVariant.error => AMultiSelectorColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
