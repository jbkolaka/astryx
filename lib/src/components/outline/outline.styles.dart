// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'outline.props.dart';

/// The resolved colors of a Outline.
@immutable
class AOutlineColors {
  /// Creates a color set.
  const AOutlineColors({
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

/// Resolves the outline colors for [variant].
AOutlineColors aOutlineColors(AstryxThemeData theme, AOutlineVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    AOutlineVariant.neutral => AOutlineColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AOutlineVariant.info => AOutlineColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AOutlineVariant.success => AOutlineColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AOutlineVariant.warning => AOutlineColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AOutlineVariant.error => AOutlineColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
