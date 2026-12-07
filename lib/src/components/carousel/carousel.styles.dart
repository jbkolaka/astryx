// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'carousel.props.dart';

/// The resolved colors of a Carousel.
@immutable
class ACarouselColors {
  /// Creates a color set.
  const ACarouselColors({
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

/// Resolves the carousel colors for [variant].
ACarouselColors aCarouselColors(
  AstryxThemeData theme,
  ACarouselVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ACarouselVariant.neutral => ACarouselColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACarouselVariant.info => ACarouselColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACarouselVariant.success => ACarouselColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACarouselVariant.warning => ACarouselColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACarouselVariant.error => ACarouselColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
