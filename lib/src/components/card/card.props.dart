// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// The visual style of a card.
enum ACardVariant {
  standard,
  transparent,
  muted,
  blue,
  cyan,
  gray,
  green,
  orange,
  pink,
  purple,
  red,
  teal,
  yellow,
}

/// Props for [ACard].
class ACardProps {
  /// Creates card props.
  const ACardProps({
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
}
