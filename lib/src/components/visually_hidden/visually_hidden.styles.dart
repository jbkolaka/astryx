// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'visually_hidden.props.dart';

/// The resolved colors of a VisuallyHidden.
@immutable
class AVisuallyHiddenColors {
  /// Creates a color set.
  const AVisuallyHiddenColors({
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

/// Resolves the visuallyhidden colors for [variant].
AVisuallyHiddenColors aVisuallyHiddenColors(
  AstryxThemeData theme,
  AVisuallyHiddenVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AVisuallyHiddenVariant.neutral => AVisuallyHiddenColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AVisuallyHiddenVariant.info => AVisuallyHiddenColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AVisuallyHiddenVariant.success => AVisuallyHiddenColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AVisuallyHiddenVariant.warning => AVisuallyHiddenColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AVisuallyHiddenVariant.error => AVisuallyHiddenColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
