// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a CopyButton.
enum ACopyButtonVariant { neutral, info, success, warning, error }

/// Props for [ACopyButton].
class ACopyButtonProps {
  /// Creates copybutton props.
  const ACopyButtonProps({
    this.label,
    this.description,
    this.variant = ACopyButtonVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACopyButtonVariant variant;
}
