// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a FieldStatus.
enum AFieldStatusVariant { neutral, info, success, warning, error }

/// Props for [AFieldStatus].
class AFieldStatusProps {
  /// Creates fieldstatus props.
  const AFieldStatusProps({
    this.label,
    this.description,
    this.variant = AFieldStatusVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AFieldStatusVariant variant;
}
