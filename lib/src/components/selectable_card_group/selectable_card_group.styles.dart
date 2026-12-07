// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'selectable_card_group.props.dart';

/// The resolved colors of a SelectableCardGroup.
@immutable
class ASelectableCardGroupColors {
  /// Creates a color set.
  const ASelectableCardGroupColors({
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

/// Resolves the selectablecardgroup colors for [variant].
ASelectableCardGroupColors aSelectableCardGroupColors(
  AstryxThemeData theme,
  ASelectableCardGroupVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ASelectableCardGroupVariant.neutral => ASelectableCardGroupColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ASelectableCardGroupVariant.info => ASelectableCardGroupColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ASelectableCardGroupVariant.success => ASelectableCardGroupColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ASelectableCardGroupVariant.warning => ASelectableCardGroupColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ASelectableCardGroupVariant.error => ASelectableCardGroupColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
