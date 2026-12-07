// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a SelectableCard.
enum ASelectableCardVariant { neutral, info, success, warning, error }

/// Props for [ASelectableCard].
class ASelectableCardProps {
  /// Creates selectablecard props.
  const ASelectableCardProps({
    this.label,
    this.description,
    this.variant = ASelectableCardVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ASelectableCardVariant variant;
}
