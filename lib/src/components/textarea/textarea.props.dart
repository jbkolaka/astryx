// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a TextArea.
enum ATextAreaVariant { neutral, info, success, warning, error }

/// Props for [ATextArea].
class ATextAreaProps {
  /// Creates textarea props.
  const ATextAreaProps({
    this.label,
    this.description,
    this.variant = ATextAreaVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ATextAreaVariant variant;
}
