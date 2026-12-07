// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Stepper.
enum AStepperVariant { neutral, info, success, warning, error }

/// Props for [AStepper].
class AStepperProps {
  /// Creates stepper props.
  const AStepperProps({
    this.label,
    this.description,
    this.variant = AStepperVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AStepperVariant variant;
}
