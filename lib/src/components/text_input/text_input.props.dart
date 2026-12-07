// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a TextInput.
enum ATextInputVariant { neutral, info, success, warning, error }

/// Props for [ATextInput].
class ATextInputProps {
  /// Creates textinput props.
  const ATextInputProps({
    this.label,
    this.description,
    this.variant = ATextInputVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ATextInputVariant variant;
}
