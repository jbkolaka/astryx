// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'toast.props.dart';

/// The resolved colors of a Toast.
@immutable
class AToastColors {
  /// Creates a color set.
  const AToastColors({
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

/// Resolves the toast colors for [variant].
AToastColors aToastColors(AstryxThemeData theme, AToastVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    AToastVariant.neutral => AToastColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AToastVariant.info => AToastColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AToastVariant.success => AToastColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AToastVariant.warning => AToastColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AToastVariant.error => AToastColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
