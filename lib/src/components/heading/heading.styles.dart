// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../type/index.dart';

import 'heading.props.dart';

/// Resolves a heading style for [level] and [type].
TextStyle aHeadingStyle(
  AstryxTypography typography,
  int level,
  AHeadingType type,
) {
  final clamped = level.clamp(1, 6);
  if (type == AHeadingType.display) {
    return switch (clamped) {
      1 => typography.display1,
      2 => typography.display2,
      3 => typography.display3,
      4 => typography.display4,
      _ => typography.display5,
    };
  }
  return switch (clamped) {
    1 => typography.heading1,
    2 => typography.heading2,
    3 => typography.heading3,
    4 => typography.heading4,
    5 => typography.heading5,
    _ => typography.heading6,
  };
}
