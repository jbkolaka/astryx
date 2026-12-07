// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a TimeInput.
enum ATimeInputVariant { neutral, info, success, warning, error }

/// Props for [ATimeInput].
class ATimeInputProps {
  /// Creates timeinput props.
  const ATimeInputProps({
    this.label,
    this.description,
    this.variant = ATimeInputVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ATimeInputVariant variant;
}
