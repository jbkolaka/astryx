// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a MultiSelector.
enum AMultiSelectorVariant { neutral, info, success, warning, error }

/// Props for [AMultiSelector].
class AMultiSelectorProps {
  /// Creates multiselector props.
  const AMultiSelectorProps({
    this.label,
    this.description,
    this.variant = AMultiSelectorVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AMultiSelectorVariant variant;
}
