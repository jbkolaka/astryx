// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'selectable_card.props.dart';

/// The resolved colors of a SelectableCard.
@immutable
class ASelectableCardColors {
  /// Creates a color set.
  const ASelectableCardColors({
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

/// Resolves the selectablecard colors for [variant].
ASelectableCardColors aSelectableCardColors(
  AstryxThemeData theme,
  ASelectableCardVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ASelectableCardVariant.neutral => ASelectableCardColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ASelectableCardVariant.info => ASelectableCardColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ASelectableCardVariant.success => ASelectableCardColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ASelectableCardVariant.warning => ASelectableCardColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ASelectableCardVariant.error => ASelectableCardColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
