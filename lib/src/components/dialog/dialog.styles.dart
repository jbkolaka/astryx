// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'dialog.props.dart';

/// The resolved colors of a Dialog.
@immutable
class ADialogColors {
  /// Creates a color set.
  const ADialogColors({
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

/// Resolves the dialog colors for [variant].
ADialogColors aDialogColors(AstryxThemeData theme, ADialogVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ADialogVariant.neutral => ADialogColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ADialogVariant.info => ADialogColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ADialogVariant.success => ADialogColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ADialogVariant.warning => ADialogColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ADialogVariant.error => ADialogColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
