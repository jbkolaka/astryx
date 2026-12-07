// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a OverflowList.
enum AOverflowListVariant { neutral, info, success, warning, error }

/// Props for [AOverflowList].
class AOverflowListProps {
  /// Creates overflowlist props.
  const AOverflowListProps({
    this.label,
    this.description,
    this.variant = AOverflowListVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AOverflowListVariant variant;
}
