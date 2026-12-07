// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a DateRangeInput.
enum ADateRangeInputVariant { neutral, info, success, warning, error }

/// Props for [ADateRangeInput].
class ADateRangeInputProps {
  /// Creates daterangeinput props.
  const ADateRangeInputProps({
    this.label,
    this.description,
    this.variant = ADateRangeInputVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ADateRangeInputVariant variant;
}
