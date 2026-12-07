// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'form_layout.props.dart';

/// The resolved colors of a FormLayout.
@immutable
class AFormLayoutColors {
  /// Creates a color set.
  const AFormLayoutColors({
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

/// Resolves the formlayout colors for [variant].
AFormLayoutColors aFormLayoutColors(
  AstryxThemeData theme,
  AFormLayoutVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AFormLayoutVariant.neutral => AFormLayoutColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AFormLayoutVariant.info => AFormLayoutColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AFormLayoutVariant.success => AFormLayoutColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AFormLayoutVariant.warning => AFormLayoutColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AFormLayoutVariant.error => AFormLayoutColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
