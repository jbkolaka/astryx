// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Table.
enum ATableVariant { neutral, info, success, warning, error }

/// Props for [ATable].
class ATableProps {
  /// Creates table props.
  const ATableProps({
    this.label,
    this.description,
    this.variant = ATableVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ATableVariant variant;
}
