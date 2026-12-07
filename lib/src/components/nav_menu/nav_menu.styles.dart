// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'nav_menu.props.dart';

/// The resolved colors of a NavMenu.
@immutable
class ANavMenuColors {
  /// Creates a color set.
  const ANavMenuColors({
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

/// Resolves the navmenu colors for [variant].
ANavMenuColors aNavMenuColors(AstryxThemeData theme, ANavMenuVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ANavMenuVariant.neutral => ANavMenuColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ANavMenuVariant.info => ANavMenuColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ANavMenuVariant.success => ANavMenuColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ANavMenuVariant.warning => ANavMenuColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ANavMenuVariant.error => ANavMenuColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
