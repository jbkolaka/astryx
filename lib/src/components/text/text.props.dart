// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// The semantic color of a text node.
enum ATextColor { primary, secondary, disabled, placeholder, accent, inherit }

/// The size rung of a text node.
enum ATextSize { xs, sm, md, lg, xl, xl2, xl3, xl4, xl5 }

/// The weight of a text node.
enum ATextWeight { regular, medium, semibold, bold }

/// Props for [AText].
class ATextProps {
  /// Creates text props.
  const ATextProps({
    required this.data,
    this.color = ATextColor.primary,
    this.size = ATextSize.md,
    this.weight = ATextWeight.regular,
    this.maxLines,
    this.overflow,
    this.textAlign,
    this.truncate = false,
  });

  /// The text to display.
  final String data;

  /// The semantic color.
  final ATextColor color;

  /// The size rung.
  final ATextSize size;

  /// The weight.
  final ATextWeight weight;

  /// The maximum number of lines.
  final int? maxLines;

  /// How to overflow the text.
  final TextOverflow? overflow;

  /// Horizontal alignment.
  final TextAlign? textAlign;

  /// Whether to clamp the text to a single line with an ellipsis.
  final bool truncate;
}
