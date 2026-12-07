// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Copy.
enum ACopyVariant { neutral, info, success, warning, error }

/// Props for [ACopy].
class ACopyProps {
  /// Creates copy props.
  const ACopyProps({
    this.label,
    this.description,
    this.variant = ACopyVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACopyVariant variant;
}
