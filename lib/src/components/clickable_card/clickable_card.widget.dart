// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';
import '../card/card.widget.dart';

export 'clickable_card.props.dart';

/// Astryx clickable card.
///
/// An [ACard] with the interaction states and semantics a link or button
/// needs.
class AClickableCard extends StatelessWidget {
  /// Creates a clickable card.
  const AClickableCard({
    super.key,
    required this.onTap,
    this.child,
    this.variant = ACardVariant.standard,
    this.padding = const EdgeInsets.all(16),
    this.semanticLabel,
  });

  /// Called when the card is activated.
  final VoidCallback onTap;

  /// The card content.
  final Widget? child;

  /// The visual variant.
  final ACardVariant variant;

  /// The inner padding.
  final EdgeInsetsGeometry padding;

  /// An optional accessibility label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Focus(
        child: ACard(
          variant: variant,
          padding: padding,
          onTap: onTap,
          child: DefaultTextStyle.merge(
            style: theme.typography.body.copyWith(
              color: theme.palette.textPrimary,
            ),
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}
