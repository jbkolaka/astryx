// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'overlay.props.dart';

/// The resolved colors of a Overlay.
@immutable
class AOverlayColors {
  /// Creates a color set.
  const AOverlayColors({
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

/// Resolves the overlay colors for [variant].
AOverlayColors aOverlayColors(AstryxThemeData theme, AOverlayVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    AOverlayVariant.neutral => AOverlayColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AOverlayVariant.info => AOverlayColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AOverlayVariant.success => AOverlayColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AOverlayVariant.warning => AOverlayColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AOverlayVariant.error => AOverlayColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
