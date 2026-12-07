// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'lightbox.props.dart';

/// The resolved colors of a Lightbox.
@immutable
class ALightboxColors {
  /// Creates a color set.
  const ALightboxColors({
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

/// Resolves the lightbox colors for [variant].
ALightboxColors aLightboxColors(
  AstryxThemeData theme,
  ALightboxVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ALightboxVariant.neutral => ALightboxColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ALightboxVariant.info => ALightboxColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ALightboxVariant.success => ALightboxColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ALightboxVariant.warning => ALightboxColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ALightboxVariant.error => ALightboxColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
