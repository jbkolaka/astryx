// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a List.
enum AListVariant { neutral, info, success, warning, error }

/// Props for [AList].
class AListProps {
  /// Creates list props.
  const AListProps({
    this.label,
    this.description,
    this.variant = AListVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AListVariant variant;
}
