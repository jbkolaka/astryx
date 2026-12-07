// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';
import 'badge.props.dart';
import 'badge.styles.dart';

export 'badge.props.dart';

/// Astryx badge.
class ABadge extends StatelessWidget {
  /// Creates a badge.
  const ABadge({
    super.key,
    this.label,
    this.variant = ABadgeVariant.neutral,
    this.dot = false,
    this.icon,
  });

  /// The badge label.
  final String? label;

  /// The semantic color.
  final ABadgeVariant variant;

  /// Whether to render a status dot before the label.
  final bool dot;

  /// Optional leading content.
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final colors = aBadgeColors(theme, variant);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: theme.radius.fullRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (dot) ...<Widget>[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: colors.foreground,
                shape: BoxShape.circle,
              ),
            ),
            if (label != null) const SizedBox(width: 4),
          ],
          if (icon != null) ...<Widget>[
            IconTheme.merge(
              data: IconThemeData(size: 12, color: colors.foreground),
              child: icon!,
            ),
            if (label != null) const SizedBox(width: 4),
          ],
          if (label != null)
            Text(
              label!,
              maxLines: 1,
              style: theme.typography.labelSmall.copyWith(
                color: colors.foreground,
                height: 1.3,
              ),
            ),
        ],
      ),
    );
  }
}
