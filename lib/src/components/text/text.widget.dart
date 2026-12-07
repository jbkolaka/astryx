// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';
import '../../themes/astryx_theme_data.dart';

import 'text.props.dart';
import 'text.styles.dart';

export 'text.props.dart';

/// Astryx text.
///
/// The lowest-level text primitive. Components use [AText] instead of raw
/// [Text] so semantic colors, sizes and truncation all resolve from the active
/// [AstryxThemeData].
class AText extends StatelessWidget {
  /// Creates text.
  const AText(
    this.data, {
    super.key,
    this.style,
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

  /// An optional style merged over the resolved theme style.
  final TextStyle? style;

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

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final resolved = _resolvedColor(theme);
    final effectiveMaxLines = maxLines ?? (truncate ? 1 : null);
    final effectiveOverflow =
        overflow ?? (truncate ? TextOverflow.ellipsis : null);

    return Text(
      data,
      style: theme.typography.body
          .copyWith(
            fontSize: aTextSize(theme, size),
            fontWeight: aTextWeight(weight),
            color: resolved,
          )
          .merge(style),
      maxLines: effectiveMaxLines,
      overflow: effectiveOverflow,
      textAlign: textAlign,
      softWrap: effectiveMaxLines == null,
    );
  }

  Color _resolvedColor(AstryxThemeData theme) {
    final palette = theme.palette;
    return switch (color) {
      ATextColor.primary => palette.textPrimary,
      ATextColor.secondary => palette.textSecondary,
      ATextColor.disabled => palette.textDisabled,
      ATextColor.placeholder => palette.textSecondary,
      ATextColor.accent => palette.accent,
      ATextColor.inherit => palette.textPrimary,
    };
  }
}
