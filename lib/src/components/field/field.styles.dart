// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'field.props.dart';

/// The resolved colors of a Field.
@immutable
class AFieldColors {
  /// Creates a color set.
  const AFieldColors({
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

/// Resolves the field colors for [variant].
AFieldColors aFieldColors(AstryxThemeData theme, AFieldVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    AFieldVariant.neutral => AFieldColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AFieldVariant.info => AFieldColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AFieldVariant.success => AFieldColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AFieldVariant.warning => AFieldColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AFieldVariant.error => AFieldColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
