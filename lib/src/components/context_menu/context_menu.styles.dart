// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'context_menu.props.dart';

/// The resolved colors of a ContextMenu.
@immutable
class AContextMenuColors {
  /// Creates a color set.
  const AContextMenuColors({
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

/// Resolves the contextmenu colors for [variant].
AContextMenuColors aContextMenuColors(
  AstryxThemeData theme,
  AContextMenuVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AContextMenuVariant.neutral => AContextMenuColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AContextMenuVariant.info => AContextMenuColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AContextMenuVariant.success => AContextMenuColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AContextMenuVariant.warning => AContextMenuColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AContextMenuVariant.error => AContextMenuColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
