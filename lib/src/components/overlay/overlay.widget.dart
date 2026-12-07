// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';

import 'overlay.props.dart';
import 'overlay.styles.dart';

export 'overlay.props.dart';

/// Astryx overlay.
class AOverlay extends StatelessWidget {
  /// Creates a overlay.
  const AOverlay({
    super.key,
    this.label,
    this.description,
    this.variant = AOverlayVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AOverlayVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final colors = aOverlayColors(theme, variant);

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
