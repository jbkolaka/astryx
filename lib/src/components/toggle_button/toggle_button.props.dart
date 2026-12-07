// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a ToggleButton.
enum AToggleButtonVariant { neutral, info, success, warning, error }

/// Props for [AToggleButton].
class AToggleButtonProps {
  /// Creates togglebutton props.
  const AToggleButtonProps({
    this.label,
    this.description,
    this.variant = AToggleButtonVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AToggleButtonVariant variant;
}
