// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'blockquote.props.dart';

/// The resolved colors of a Blockquote.
@immutable
class ABlockquoteColors {
  /// Creates a color set.
  const ABlockquoteColors({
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

/// Resolves the blockquote colors for [variant].
ABlockquoteColors aBlockquoteColors(
  AstryxThemeData theme,
  ABlockquoteVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ABlockquoteVariant.neutral => ABlockquoteColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ABlockquoteVariant.info => ABlockquoteColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ABlockquoteVariant.success => ABlockquoteColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ABlockquoteVariant.warning => ABlockquoteColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ABlockquoteVariant.error => ABlockquoteColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
