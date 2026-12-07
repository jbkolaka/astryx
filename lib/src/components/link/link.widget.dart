// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';
import '../internal/primitives.dart';

import 'link.styles.dart';

export 'link.props.dart';

/// Astryx inline link.
class ALink extends StatelessWidget {
  /// Creates a link.
  const ALink(
    this.label, {
    super.key,
    this.onTap,
    this.color,
    this.underline = false,
    this.external = false,
    this.semanticLabel,
  });

  /// The visible label.
  final String label;

  /// Called when the link is activated.
  final VoidCallback? onTap;

  /// An optional color override.
  final Color? color;

  /// Whether to underline the link at rest.
  final bool underline;

  /// Whether the link opens an external destination.
  final bool external;

  /// An accessibility label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    return Semantics(
      link: true,
      label: semanticLabel ?? label,
      child: AInteractive(
        enabled: onTap != null,
        onPressed: onTap,
        builder: (context, state, hovered, focused) {
          final resolved = aLinkColor(
            theme,
            disabled: onTap == null,
            color: color,
          );
          return Text(
            external ? '$label \u2197' : label,
            style: theme.typography.body.copyWith(
              color: resolved,
              decoration: aLinkDecoration(
                hovered: hovered || state == AWidgetState.focused,
                underline: underline,
              ),
              decorationColor: resolved,
            ),
          );
        },
      ),
    );
  }
}
