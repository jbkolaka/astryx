// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'radio_list.props.dart';

/// The resolved colors of a RadioList.
@immutable
class ARadioListColors {
  /// Creates a color set.
  const ARadioListColors({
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

/// Resolves the radiolist colors for [variant].
ARadioListColors aRadioListColors(
  AstryxThemeData theme,
  ARadioListVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ARadioListVariant.neutral => ARadioListColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ARadioListVariant.info => ARadioListColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ARadioListVariant.success => ARadioListColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ARadioListVariant.warning => ARadioListColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ARadioListVariant.error => ARadioListColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
