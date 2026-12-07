// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'typeahead.props.dart';

/// The resolved colors of a Typeahead.
@immutable
class ATypeaheadColors {
  /// Creates a color set.
  const ATypeaheadColors({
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

/// Resolves the typeahead colors for [variant].
ATypeaheadColors aTypeaheadColors(
  AstryxThemeData theme,
  ATypeaheadVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ATypeaheadVariant.neutral => ATypeaheadColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ATypeaheadVariant.info => ATypeaheadColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ATypeaheadVariant.success => ATypeaheadColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ATypeaheadVariant.warning => ATypeaheadColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ATypeaheadVariant.error => ATypeaheadColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
