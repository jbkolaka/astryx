// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';

import 'status_dot.props.dart';
import 'status_dot.styles.dart';

export 'status_dot.props.dart';

/// Astryx statusdot.
class AStatusDot extends StatelessWidget {
  /// Creates a statusdot.
  const AStatusDot({
    super.key,
    this.label,
    this.description,
    this.variant = AStatusDotVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AStatusDotVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final colors = aStatusDotColors(theme, variant);

    final List<Widget> children = <Widget>[];
    if (label != null) {
      children.add(
        Text(
          label!,
          style: theme.typography.labelSmall.copyWith(
            color: colors.foreground,
            height: 1.3,
          ),
        ),
      );
    }
    if (description != null) {
      children.add(
        Text(
          description!,
          style: theme.typography.caption.copyWith(
            color: colors.foreground,
            height: 1.3,
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: theme.radius.fullRadius,
        border: Border.all(color: colors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}
