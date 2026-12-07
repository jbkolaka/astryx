// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

/// Resolves the link color.
Color aLinkColor(AstryxThemeData theme, {bool disabled = false, Color? color}) {
  if (color != null) {
    return color;
  }
  return disabled ? theme.palette.textDisabled : theme.palette.accent;
}

/// The decoration for a link.
TextDecoration aLinkDecoration({
  required bool hovered,
  required bool underline,
}) => hovered || underline ? TextDecoration.underline : TextDecoration.none;
