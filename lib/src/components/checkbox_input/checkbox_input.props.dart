// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a CheckboxInput.
enum ACheckboxInputVariant { neutral, info, success, warning, error }

/// Props for [ACheckboxInput].
class ACheckboxInputProps {
  /// Creates checkboxinput props.
  const ACheckboxInputProps({
    this.label,
    this.description,
    this.variant = ACheckboxInputVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACheckboxInputVariant variant;
}
