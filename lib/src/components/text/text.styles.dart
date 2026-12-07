// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';
import '../../type/index.dart';

import 'text.props.dart';

/// Resolves the font size for [size] from a theme.
double aTextSize(AstryxThemeData theme, ATextSize size) {
  final scale = theme.typography.scale;
  return switch (size) {
    ATextSize.xs => scale.xs,
    ATextSize.sm => scale.sm,
    ATextSize.md => scale.md,
    ATextSize.lg => scale.lg,
    ATextSize.xl => scale.xl,
    ATextSize.xl2 => scale.xl2,
    ATextSize.xl3 => scale.xl3,
    ATextSize.xl4 => scale.xl4,
    ATextSize.xl5 => scale.xl5,
  };
}

/// Resolves a font weight.
FontWeight aTextWeight(ATextWeight weight) => switch (weight) {
  ATextWeight.regular => regular,
  ATextWeight.medium => medium,
  ATextWeight.semibold => semibold,
  ATextWeight.bold => bold,
};
