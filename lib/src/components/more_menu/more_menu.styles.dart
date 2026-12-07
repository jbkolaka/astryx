// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'more_menu.props.dart';

/// The resolved colors of a MoreMenu.
@immutable
class AMoreMenuColors {
  /// Creates a color set.
  const AMoreMenuColors({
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

/// Resolves the moremenu colors for [variant].
AMoreMenuColors aMoreMenuColors(
  AstryxThemeData theme,
  AMoreMenuVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AMoreMenuVariant.neutral => AMoreMenuColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AMoreMenuVariant.info => AMoreMenuColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AMoreMenuVariant.success => AMoreMenuColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AMoreMenuVariant.warning => AMoreMenuColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AMoreMenuVariant.error => AMoreMenuColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
