// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a VisuallyHidden.
enum AVisuallyHiddenVariant { neutral, info, success, warning, error }

/// Props for [AVisuallyHidden].
class AVisuallyHiddenProps {
  /// Creates visuallyhidden props.
  const AVisuallyHiddenProps({
    this.label,
    this.description,
    this.variant = AVisuallyHiddenVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AVisuallyHiddenVariant variant;
}
