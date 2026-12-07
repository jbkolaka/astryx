// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Skeleton.
enum ASkeletonVariant { neutral, info, success, warning, error }

/// Props for [ASkeleton].
class ASkeletonProps {
  /// Creates skeleton props.
  const ASkeletonProps({
    this.label,
    this.description,
    this.variant = ASkeletonVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ASkeletonVariant variant;
}
