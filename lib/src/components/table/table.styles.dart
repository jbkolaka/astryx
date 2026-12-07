// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'table.props.dart';

/// The resolved colors of a Table.
@immutable
class ATableColors {
  /// Creates a color set.
  const ATableColors({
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

/// Resolves the table colors for [variant].
ATableColors aTableColors(AstryxThemeData theme, ATableVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ATableVariant.neutral => ATableColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ATableVariant.info => ATableColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ATableVariant.success => ATableColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ATableVariant.warning => ATableColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ATableVariant.error => ATableColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
