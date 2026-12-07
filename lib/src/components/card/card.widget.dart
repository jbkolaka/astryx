// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';
import '../internal/primitives.dart';

import 'card.props.dart';
import 'card.styles.dart';

export 'card.props.dart';

/// Astryx card.
///
/// A token-styled surface with the standard, transparent, muted and named
/// color variants. Pass [onTap] to make it interactive; [AClickableCard] is a
/// named convenience for that case.
class ACard extends StatelessWidget {
  /// Creates a card.
  const ACard({
    super.key,
    this.child,
    this.variant = ACardVariant.standard,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  /// The card content.
  final Widget? child;

  /// The visual variant.
  final ACardVariant variant;

  /// The inner padding.
  final EdgeInsetsGeometry padding;

  /// Called when the card is tapped.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final colors = aCardColors(theme, variant);

    Widget surface = AnimatedContainer(
      duration: theme.motion.fast,
      curve: theme.motion.curve,
      padding: padding,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: theme.radius.containerRadius,
        border: Border.all(color: colors.border),
      ),
      child: child,
    );

    if (onTap == null) {
      return surface;
    }

    return AInteractive(
      onPressed: onTap,
      builder: (context, state, hovered, focused) {
        if (hovered || state == AWidgetState.focused) {
          surface = AnimatedContainer(
            duration: theme.motion.fast,
            curve: theme.motion.curve,
            padding: padding,
            decoration: BoxDecoration(
              color: Color.alphaBlend(
                theme.palette.overlayHover,
                colors.background,
              ),
              borderRadius: theme.radius.containerRadius,
              border: Border.all(
                color: focused ? theme.palette.accent : colors.border,
              ),
            ),
            child: child,
          );
        }
        return surface;
      },
    );
  }
}
