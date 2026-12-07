// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';

import 'hover_card.props.dart';
import 'hover_card.styles.dart';

export 'hover_card.props.dart';

/// Astryx hovercard.
class AHoverCard extends StatelessWidget {
  /// Creates a hovercard.
  const AHoverCard({
    super.key,
    this.label,
    this.description,
    this.variant = AHoverCardVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AHoverCardVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final colors = aHoverCardColors(theme, variant);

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
