// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'alert.props.dart';

/// The resolved colors of a Alert.
@immutable
class AAlertColors {
  /// Creates a color set.
  const AAlertColors({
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

/// Resolves the alert colors for [variant].
AAlertColors aAlertColors(AstryxThemeData theme, AAlertVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    AAlertVariant.neutral => AAlertColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AAlertVariant.info => AAlertColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AAlertVariant.success => AAlertColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AAlertVariant.warning => AAlertColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AAlertVariant.error => AAlertColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
