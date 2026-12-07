// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';
import '../internal/primitives.dart';

import 'heading.props.dart';
import 'heading.styles.dart';

export 'heading.props.dart';

/// Astryx heading.
///
/// Maps [level] and [type] onto the theme's modular type ladder, so headings
/// respond to the active theme instead of hard-coded sizes.
class AHeading extends StatelessWidget {
  /// Creates a heading.
  const AHeading(
    this.data, {
    super.key,
    this.level = 1,
    this.type = AHeadingType.heading,
    this.color,
    this.textAlign,
    this.style,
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

  /// An optional style merged over the resolved heading style.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final base = aHeadingStyle(theme.typography, level, type);
    final resolved = color ?? textColorFor(theme);

    return Text(
      data,
      style: base.copyWith(color: resolved).merge(style),
      textAlign: textAlign,
    );
  }
}
