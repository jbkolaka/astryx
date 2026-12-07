// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'collapsible.props.dart';

/// The resolved colors of a Collapsible.
@immutable
class ACollapsibleColors {
  /// Creates a color set.
  const ACollapsibleColors({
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

/// Resolves the collapsible colors for [variant].
ACollapsibleColors aCollapsibleColors(
  AstryxThemeData theme,
  ACollapsibleVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ACollapsibleVariant.neutral => ACollapsibleColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACollapsibleVariant.info => ACollapsibleColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACollapsibleVariant.success => ACollapsibleColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACollapsibleVariant.warning => ACollapsibleColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACollapsibleVariant.error => ACollapsibleColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
