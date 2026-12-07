// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a ComplexSelector.
enum AComplexSelectorVariant { neutral, info, success, warning, error }

/// Props for [AComplexSelector].
class AComplexSelectorProps {
  /// Creates complexselector props.
  const AComplexSelectorProps({
    this.label,
    this.description,
    this.variant = AComplexSelectorVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AComplexSelectorVariant variant;
}
