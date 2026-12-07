// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../card/card.props.dart';

/// Props for [AClickableCard].
class AClickableCardProps {
  /// Creates clickable-card props.
  const AClickableCardProps({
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
}
