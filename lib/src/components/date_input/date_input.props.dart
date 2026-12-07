// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a DateInput.
enum ADateInputVariant { neutral, info, success, warning, error }

/// Props for [ADateInput].
class ADateInputProps {
  /// Creates dateinput props.
  const ADateInputProps({
    this.label,
    this.description,
    this.variant = ADateInputVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ADateInputVariant variant;
}
