// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'app_shell.props.dart';

/// The resolved colors of a AppShell.
@immutable
class AAppShellColors {
  /// Creates a color set.
  const AAppShellColors({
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

/// Resolves the appshell colors for [variant].
AAppShellColors aAppShellColors(
  AstryxThemeData theme,
  AAppShellVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AAppShellVariant.neutral => AAppShellColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AAppShellVariant.info => AAppShellColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AAppShellVariant.success => AAppShellColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AAppShellVariant.warning => AAppShellColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AAppShellVariant.error => AAppShellColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
