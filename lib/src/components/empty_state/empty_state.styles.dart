// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'empty_state.props.dart';

/// The resolved colors of a EmptyState.
@immutable
class AEmptyStateColors {
  /// Creates a color set.
  const AEmptyStateColors({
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

/// Resolves the emptystate colors for [variant].
AEmptyStateColors aEmptyStateColors(
  AstryxThemeData theme,
  AEmptyStateVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    AEmptyStateVariant.neutral => AEmptyStateColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    AEmptyStateVariant.info => AEmptyStateColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    AEmptyStateVariant.success => AEmptyStateColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    AEmptyStateVariant.warning => AEmptyStateColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    AEmptyStateVariant.error => AEmptyStateColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
