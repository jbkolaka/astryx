// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'timestamp.props.dart';

/// The resolved colors of a Timestamp.
@immutable
class ATimestampColors {
  /// Creates a color set.
  const ATimestampColors({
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

/// Resolves the timestamp colors for [variant].
ATimestampColors aTimestampColors(
  AstryxThemeData theme,
  ATimestampVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ATimestampVariant.neutral => ATimestampColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ATimestampVariant.info => ATimestampColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ATimestampVariant.success => ATimestampColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ATimestampVariant.warning => ATimestampColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ATimestampVariant.error => ATimestampColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
