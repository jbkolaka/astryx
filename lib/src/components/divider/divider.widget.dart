// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';
import 'divider.props.dart';
import 'divider.styles.dart';

export 'divider.props.dart';

/// Astryx divider.
class ADivider extends StatelessWidget {
  /// Creates a divider.
  const ADivider({
    super.key,
    this.orientation = ADividerOrientation.horizontal,
    this.variant = ADividerVariant.subtle,
    this.inset = 0,
  });

  /// The divider orientation.
  final ADividerOrientation orientation;

  /// The visual weight.
  final ADividerVariant variant;

  /// Inset from the leading and trailing edges.
  final double inset;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final color = aDividerColor(theme, variant);
    final horizontal = orientation == ADividerOrientation.horizontal;
    return SizedBox(
      height: horizontal ? 1 : null,
      width: horizontal ? null : 1,
      child: Padding(
        padding: horizontal
            ? EdgeInsets.symmetric(horizontal: inset)
            : EdgeInsets.symmetric(vertical: inset),
        child: ColoredBox(color: color, child: const SizedBox.expand()),
      ),
    );
  }
}
