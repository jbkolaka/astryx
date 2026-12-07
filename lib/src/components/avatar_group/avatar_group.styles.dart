// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'avatar_group.props.dart';

/// The resolved colors of a AvatarGroup.
@immutable
class AAvatarGroupColors {
  /// Creates a color set.
  const AAvatarGroupColors({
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

/// Resolves the avatargroup colors for [variant].
AAvatarGroupColors aAvatarGroupColors(
  AstryxThemeData theme,
  AAvatarGroupVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AAvatarGroupVariant.neutral => AAvatarGroupColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AAvatarGroupVariant.info => AAvatarGroupColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AAvatarGroupVariant.success => AAvatarGroupColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AAvatarGroupVariant.warning => AAvatarGroupColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AAvatarGroupVariant.error => AAvatarGroupColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
