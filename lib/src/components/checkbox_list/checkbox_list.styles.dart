// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'checkbox_list.props.dart';

/// The resolved colors of a CheckboxList.
@immutable
class ACheckboxListColors {
  /// Creates a color set.
  const ACheckboxListColors({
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

/// Resolves the checkboxlist colors for [variant].
ACheckboxListColors aCheckboxListColors(
  AstryxThemeData theme,
  ACheckboxListVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ACheckboxListVariant.neutral => ACheckboxListColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACheckboxListVariant.info => ACheckboxListColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACheckboxListVariant.success => ACheckboxListColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACheckboxListVariant.warning => ACheckboxListColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACheckboxListVariant.error => ACheckboxListColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
