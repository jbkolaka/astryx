// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'markdown.props.dart';

/// The resolved colors of a Markdown.
@immutable
class AMarkdownColors {
  /// Creates a color set.
  const AMarkdownColors({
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

/// Resolves the markdown colors for [variant].
AMarkdownColors aMarkdownColors(
  AstryxThemeData theme,
  AMarkdownVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AMarkdownVariant.neutral => AMarkdownColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AMarkdownVariant.info => AMarkdownColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AMarkdownVariant.success => AMarkdownColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AMarkdownVariant.warning => AMarkdownColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AMarkdownVariant.error => AMarkdownColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
