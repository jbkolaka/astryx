// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'field_status.props.dart';

/// The resolved colors of a FieldStatus.
@immutable
class AFieldStatusColors {
  /// Creates a color set.
  const AFieldStatusColors({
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

/// Resolves the fieldstatus colors for [variant].
AFieldStatusColors aFieldStatusColors(
  AstryxThemeData theme,
  AFieldStatusVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AFieldStatusVariant.neutral => AFieldStatusColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AFieldStatusVariant.info => AFieldStatusColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AFieldStatusVariant.success => AFieldStatusColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AFieldStatusVariant.warning => AFieldStatusColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AFieldStatusVariant.error => AFieldStatusColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
