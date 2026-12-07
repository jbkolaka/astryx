// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// Astryx font-weight tokens.
const FontWeight light = FontWeight.w300;
const FontWeight regular = FontWeight.w400;
const FontWeight medium = FontWeight.w500;
const FontWeight semibold = FontWeight.w600;
const FontWeight bold = FontWeight.w700;

/// Named font weights used by the type ladder.
enum AstryxFontWeight {
  light(FontWeight.w300),
  regular(FontWeight.w400),
  medium(FontWeight.w500),
  semibold(FontWeight.w600),
  bold(FontWeight.w700);

  const AstryxFontWeight(this.value);

  /// The Flutter weight.
  final FontWeight value;
}

/// Lookup table for CSS-style weight names.
const Map<String, FontWeight> fontWeightNames = <String, FontWeight>{
  'light': light,
  'regular': regular,
  'medium': medium,
  'semibold': semibold,
  'bold': bold,
};
