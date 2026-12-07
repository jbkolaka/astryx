// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../layout/index.dart';
import '../../themes/astryx_theme_data.dart';

/// Resolves the default icon color.
Color aIconColor(
  AstryxThemeData theme, {
  bool secondary = false,
  bool disabled = false,
}) {
  if (disabled) {
    return theme.palette.iconDisabled;
  }
  return secondary ? theme.palette.iconSecondary : theme.palette.iconPrimary;
}

/// Resolves an icon size.
double aIconSize(double? size, {AstryxSize control = AstryxSize.md}) =>
    size ?? (control == AstryxSize.sm ? iconSizeSm : iconSizeLg);
