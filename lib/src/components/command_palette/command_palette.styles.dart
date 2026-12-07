// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'command_palette.props.dart';

/// The resolved colors of a CommandPalette.
@immutable
class ACommandPaletteColors {
  /// Creates a color set.
  const ACommandPaletteColors({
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

/// Resolves the commandpalette colors for [variant].
ACommandPaletteColors aCommandPaletteColors(
  AstryxThemeData theme,
  ACommandPaletteVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ACommandPaletteVariant.neutral => ACommandPaletteColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACommandPaletteVariant.info => ACommandPaletteColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACommandPaletteVariant.success => ACommandPaletteColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACommandPaletteVariant.warning => ACommandPaletteColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACommandPaletteVariant.error => ACommandPaletteColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
