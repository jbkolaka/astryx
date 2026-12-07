// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'citation.props.dart';

/// The resolved colors of a Citation.
@immutable
class ACitationColors {
  /// Creates a color set.
  const ACitationColors({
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

/// Resolves the citation colors for [variant].
ACitationColors aCitationColors(
  AstryxThemeData theme,
  ACitationVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ACitationVariant.neutral => ACitationColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACitationVariant.info => ACitationColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACitationVariant.success => ACitationColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACitationVariant.warning => ACitationColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACitationVariant.error => ACitationColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
