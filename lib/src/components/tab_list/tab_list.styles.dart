// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'tab_list.props.dart';

/// The resolved colors of a TabList.
@immutable
class ATabListColors {
  /// Creates a color set.
  const ATabListColors({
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

/// Resolves the tablist colors for [variant].
ATabListColors aTabListColors(AstryxThemeData theme, ATabListVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ATabListVariant.neutral => ATabListColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ATabListVariant.info => ATabListColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ATabListVariant.success => ATabListColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ATabListVariant.warning => ATabListColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ATabListVariant.error => ATabListColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
