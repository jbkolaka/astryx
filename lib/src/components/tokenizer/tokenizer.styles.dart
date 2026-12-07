// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'tokenizer.props.dart';

/// The resolved colors of a Tokenizer.
@immutable
class ATokenizerColors {
  /// Creates a color set.
  const ATokenizerColors({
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

/// Resolves the tokenizer colors for [variant].
ATokenizerColors aTokenizerColors(
  AstryxThemeData theme,
  ATokenizerVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ATokenizerVariant.neutral => ATokenizerColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ATokenizerVariant.info => ATokenizerColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ATokenizerVariant.success => ATokenizerColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ATokenizerVariant.warning => ATokenizerColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ATokenizerVariant.error => ATokenizerColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
