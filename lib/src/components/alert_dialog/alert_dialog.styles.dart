// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'alert_dialog.props.dart';

/// The resolved colors of a AlertDialog.
@immutable
class AAlertDialogColors {
  /// Creates a color set.
  const AAlertDialogColors({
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

/// Resolves the alertdialog colors for [variant].
AAlertDialogColors aAlertDialogColors(
  AstryxThemeData theme,
  AAlertDialogVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AAlertDialogVariant.neutral => AAlertDialogColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AAlertDialogVariant.info => AAlertDialogColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AAlertDialogVariant.success => AAlertDialogColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AAlertDialogVariant.warning => AAlertDialogColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AAlertDialogVariant.error => AAlertDialogColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
