// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'comment_pin.props.dart';

/// The resolved colors of a CommentPin.
@immutable
class ACommentPinColors {
  /// Creates a color set.
  const ACommentPinColors({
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

/// Resolves the commentpin colors for [variant].
ACommentPinColors aCommentPinColors(
  AstryxThemeData theme,
  ACommentPinVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ACommentPinVariant.neutral => ACommentPinColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ACommentPinVariant.info => ACommentPinColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ACommentPinVariant.success => ACommentPinColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ACommentPinVariant.warning => ACommentPinColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ACommentPinVariant.error => ACommentPinColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
