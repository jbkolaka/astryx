// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a TreeList.
enum ATreeListVariant { neutral, info, success, warning, error }

/// Props for [ATreeList].
class ATreeListProps {
  /// Creates treelist props.
  const ATreeListProps({
    this.label,
    this.description,
    this.variant = ATreeListVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ATreeListVariant variant;
}
