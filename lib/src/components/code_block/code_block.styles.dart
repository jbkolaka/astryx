// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'code_block.props.dart';

/// The resolved colors of a CodeBlock.
@immutable
class ACodeBlockColors {
  /// Creates a color set.
  const ACodeBlockColors({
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

/// Resolves the codeblock colors for [variant].
ACodeBlockColors aCodeBlockColors(
  AstryxThemeData theme,
  ACodeBlockVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ACodeBlockVariant.neutral => ACodeBlockColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACodeBlockVariant.info => ACodeBlockColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACodeBlockVariant.success => ACodeBlockColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACodeBlockVariant.warning => ACodeBlockColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACodeBlockVariant.error => ACodeBlockColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
