// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a SelectableCardGroup.
enum ASelectableCardGroupVariant { neutral, info, success, warning, error }

/// Props for [ASelectableCardGroup].
class ASelectableCardGroupProps {
  /// Creates selectablecardgroup props.
  const ASelectableCardGroupProps({
    this.label,
    this.description,
    this.variant = ASelectableCardGroupVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ASelectableCardGroupVariant variant;
}
