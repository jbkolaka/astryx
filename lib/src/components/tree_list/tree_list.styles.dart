// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'tree_list.props.dart';

/// The resolved colors of a TreeList.
@immutable
class ATreeListColors {
  /// Creates a color set.
  const ATreeListColors({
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

/// Resolves the treelist colors for [variant].
ATreeListColors aTreeListColors(
  AstryxThemeData theme,
  ATreeListVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ATreeListVariant.neutral => ATreeListColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ATreeListVariant.info => ATreeListColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ATreeListVariant.success => ATreeListColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ATreeListVariant.warning => ATreeListColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ATreeListVariant.error => ATreeListColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
