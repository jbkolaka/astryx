// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Field.
enum AFieldVariant { neutral, info, success, warning, error }

/// Props for [AField].
class AFieldProps {
  /// Creates field props.
  const AFieldProps({
    this.label,
    this.description,
    this.variant = AFieldVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AFieldVariant variant;
}
