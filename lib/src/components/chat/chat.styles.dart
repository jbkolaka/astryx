// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'chat.props.dart';

/// The resolved colors of a Chat.
@immutable
class AChatColors {
  /// Creates a color set.
  const AChatColors({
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

/// Resolves the chat colors for [variant].
AChatColors aChatColors(AstryxThemeData theme, AChatVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    AChatVariant.neutral => AChatColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AChatVariant.info => AChatColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AChatVariant.success => AChatColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AChatVariant.warning => AChatColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AChatVariant.error => AChatColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
