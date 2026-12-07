// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'avatar.props.dart';

/// The resolved colors of a Avatar.
@immutable
class AAvatarColors {
  /// Creates a color set.
  const AAvatarColors({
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

/// Resolves the avatar colors for [variant].
AAvatarColors aAvatarColors(AstryxThemeData theme, AAvatarVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    AAvatarVariant.neutral => AAvatarColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AAvatarVariant.info => AAvatarColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AAvatarVariant.success => AAvatarColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AAvatarVariant.warning => AAvatarColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AAvatarVariant.error => AAvatarColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
