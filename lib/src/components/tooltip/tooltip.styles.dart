// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

/// The decoration for a tooltip surface.
BoxDecoration aTooltipDecoration(AstryxThemeData theme) => BoxDecoration(
  color: theme.palette.backgroundInverted,
  borderRadius: theme.radius.elementRadius,
);

/// The text style for a tooltip.
TextStyle aTooltipTextStyle(AstryxThemeData theme) =>
    theme.typography.caption.copyWith(color: theme.palette.onDark);
