// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'dropdown_menu.props.dart';

/// The resolved colors of a DropdownMenu.
@immutable
class ADropdownMenuColors {
  /// Creates a color set.
  const ADropdownMenuColors({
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

/// Resolves the dropdownmenu colors for [variant].
ADropdownMenuColors aDropdownMenuColors(
  AstryxThemeData theme,
  ADropdownMenuVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ADropdownMenuVariant.neutral => ADropdownMenuColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ADropdownMenuVariant.info => ADropdownMenuColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ADropdownMenuVariant.success => ADropdownMenuColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ADropdownMenuVariant.warning => ADropdownMenuColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ADropdownMenuVariant.error => ADropdownMenuColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
