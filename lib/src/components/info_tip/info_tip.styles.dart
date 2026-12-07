// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'info_tip.props.dart';

/// The resolved colors of a InfoTip.
@immutable
class AInfoTipColors {
  /// Creates a color set.
  const AInfoTipColors({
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

/// Resolves the infotip colors for [variant].
AInfoTipColors aInfoTipColors(AstryxThemeData theme, AInfoTipVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    AInfoTipVariant.neutral => AInfoTipColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AInfoTipVariant.info => AInfoTipColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AInfoTipVariant.success => AInfoTipColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AInfoTipVariant.warning => AInfoTipColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AInfoTipVariant.error => AInfoTipColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
