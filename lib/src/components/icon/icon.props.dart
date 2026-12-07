// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// Props for [AIcon].
class AIconProps {
  /// Creates icon props.
  const AIconProps({
    required this.icon,
    this.size,
    this.color,
    this.semanticLabel,
  });

  /// The icon glyph.
  final IconData icon;

  /// The icon size in logical pixels.
  final double? size;

  /// An optional color override.
  final Color? color;

  /// An accessibility label.
  final String? semanticLabel;
}
