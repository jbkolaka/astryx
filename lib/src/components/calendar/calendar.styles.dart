// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'calendar.props.dart';

/// The resolved colors of a Calendar.
@immutable
class ACalendarColors {
  /// Creates a color set.
  const ACalendarColors({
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

/// Resolves the calendar colors for [variant].
ACalendarColors aCalendarColors(
  AstryxThemeData theme,
  ACalendarVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ACalendarVariant.neutral => ACalendarColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACalendarVariant.info => ACalendarColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACalendarVariant.success => ACalendarColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACalendarVariant.warning => ACalendarColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACalendarVariant.error => ACalendarColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
