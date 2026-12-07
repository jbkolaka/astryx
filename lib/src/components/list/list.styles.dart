// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'list.props.dart';

/// The resolved colors of a List.
@immutable
class AListColors {
  /// Creates a color set.
  const AListColors({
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

/// Resolves the list colors for [variant].
AListColors aListColors(AstryxThemeData theme, AListVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    AListVariant.neutral => AListColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AListVariant.info => AListColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AListVariant.success => AListColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AListVariant.warning => AListColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AListVariant.error => AListColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
