// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a NumberInput.
enum ANumberInputVariant { neutral, info, success, warning, error }

/// Props for [ANumberInput].
class ANumberInputProps {
  /// Creates numberinput props.
  const ANumberInputProps({
    this.label,
    this.description,
    this.variant = ANumberInputVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ANumberInputVariant variant;
}
