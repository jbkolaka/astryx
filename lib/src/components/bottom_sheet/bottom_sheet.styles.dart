// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'bottom_sheet.props.dart';

/// The resolved colors of a BottomSheet.
@immutable
class ABottomSheetColors {
  /// Creates a color set.
  const ABottomSheetColors({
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

/// Resolves the bottomsheet colors for [variant].
ABottomSheetColors aBottomSheetColors(
  AstryxThemeData theme,
  ABottomSheetVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ABottomSheetVariant.neutral => ABottomSheetColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ABottomSheetVariant.info => ABottomSheetColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ABottomSheetVariant.success => ABottomSheetColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ABottomSheetVariant.warning => ABottomSheetColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ABottomSheetVariant.error => ABottomSheetColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
