// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'input_group.props.dart';

/// The resolved colors of a InputGroup.
@immutable
class AInputGroupColors {
  /// Creates a color set.
  const AInputGroupColors({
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

/// Resolves the inputgroup colors for [variant].
AInputGroupColors aInputGroupColors(
  AstryxThemeData theme,
  AInputGroupVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AInputGroupVariant.neutral => AInputGroupColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AInputGroupVariant.info => AInputGroupColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AInputGroupVariant.success => AInputGroupColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AInputGroupVariant.warning => AInputGroupColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AInputGroupVariant.error => AInputGroupColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
