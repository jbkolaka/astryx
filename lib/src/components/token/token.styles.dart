// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'token.props.dart';

/// The resolved colors of a Token.
@immutable
class ATokenColors {
  /// Creates a color set.
  const ATokenColors({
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

/// Resolves the token colors for [variant].
ATokenColors aTokenColors(AstryxThemeData theme, ATokenVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ATokenVariant.neutral => ATokenColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ATokenVariant.info => ATokenColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ATokenVariant.success => ATokenColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ATokenVariant.warning => ATokenColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ATokenVariant.error => ATokenColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
