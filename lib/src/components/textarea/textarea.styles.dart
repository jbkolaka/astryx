// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'textarea.props.dart';

/// The resolved colors of a TextArea.
@immutable
class ATextAreaColors {
  /// Creates a color set.
  const ATextAreaColors({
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

/// Resolves the textarea colors for [variant].
ATextAreaColors aTextAreaColors(
  AstryxThemeData theme,
  ATextAreaVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ATextAreaVariant.neutral => ATextAreaColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ATextAreaVariant.info => ATextAreaColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ATextAreaVariant.success => ATextAreaColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ATextAreaVariant.warning => ATextAreaColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ATextAreaVariant.error => ATextAreaColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
