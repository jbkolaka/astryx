// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'transfer_list.props.dart';

/// The resolved colors of a TransferList.
@immutable
class ATransferListColors {
  /// Creates a color set.
  const ATransferListColors({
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

/// Resolves the transferlist colors for [variant].
ATransferListColors aTransferListColors(
  AstryxThemeData theme,
  ATransferListVariant variant,
) {
  final palette = theme.palette;
  return switch (variant) {
    ATransferListVariant.neutral => ATransferListColors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    ATransferListVariant.info => ATransferListColors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    ATransferListVariant.success => ATransferListColors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    ATransferListVariant.warning => ATransferListColors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    ATransferListVariant.error => ATransferListColors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  };
}
