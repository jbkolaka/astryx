// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// The kind of heading.
enum AHeadingType { heading, display }

/// Props for [AHeading].
class AHeadingProps {
  /// Creates heading props.
  const AHeadingProps({
    required this.data,
    this.level = 1,
    this.type = AHeadingType.heading,
    this.color,
    this.textAlign,
  });

  /// The heading text.
  final String data;

  /// The heading level, 1–6.
  final int level;

  /// Whether this is a display heading.
  final AHeadingType type;

  /// An optional color override.
  final Color? color;

  /// Horizontal alignment.
  final TextAlign? textAlign;
}
