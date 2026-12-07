// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'card.props.dart';

/// The resolved surface colors of a card.
@immutable
class ACardColors {
  /// Creates a color set.
  const ACardColors({required this.background, required this.border});

  /// The fill.
  final Color background;

  /// The border color.
  final Color border;
}

/// Resolves the card colors for [variant].
ACardColors aCardColors(AstryxThemeData theme, ACardVariant variant) {
  final palette = theme.palette;
  return switch (variant) {
    ACardVariant.standard => ACardColors(
      background: palette.backgroundCard,
      border: palette.border,
    ),
    ACardVariant.transparent => ACardColors(
      background: const Color(0x00000000),
      border: palette.border,
    ),
    ACardVariant.muted => ACardColors(
      background: palette.backgroundMuted,
      border: palette.border,
    ),
    ACardVariant.blue => ACardColors(
      background: palette.backgroundBlue,
      border: palette.borderBlue,
    ),
    ACardVariant.cyan => ACardColors(
      background: palette.backgroundCyan,
      border: palette.borderCyan,
    ),
    ACardVariant.gray => ACardColors(
      background: palette.backgroundGray,
      border: palette.borderGray,
    ),
    ACardVariant.green => ACardColors(
      background: palette.backgroundGreen,
      border: palette.borderGreen,
    ),
    ACardVariant.orange => ACardColors(
      background: palette.backgroundOrange,
      border: palette.borderOrange,
    ),
    ACardVariant.pink => ACardColors(
      background: palette.backgroundPink,
      border: palette.borderPink,
    ),
    ACardVariant.purple => ACardColors(
      background: palette.backgroundPurple,
      border: palette.borderPurple,
    ),
    ACardVariant.red => ACardColors(
      background: palette.backgroundRed,
      border: palette.borderRed,
    ),
    ACardVariant.teal => ACardColors(
      background: palette.backgroundTeal,
      border: palette.borderTeal,
    ),
    ACardVariant.yellow => ACardColors(
      background: palette.backgroundYellow,
      border: palette.borderYellow,
    ),
  };
}
