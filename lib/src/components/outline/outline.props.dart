// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Outline.
enum AOutlineVariant { neutral, info, success, warning, error }

/// Props for [AOutline].
class AOutlineProps {
  /// Creates outline props.
  const AOutlineProps({
    this.label,
    this.description,
    this.variant = AOutlineVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AOutlineVariant variant;
}
