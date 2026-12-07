// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a CheckboxList.
enum ACheckboxListVariant { neutral, info, success, warning, error }

/// Props for [ACheckboxList].
class ACheckboxListProps {
  /// Creates checkboxlist props.
  const ACheckboxListProps({
    this.label,
    this.description,
    this.variant = ACheckboxListVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACheckboxListVariant variant;
}
