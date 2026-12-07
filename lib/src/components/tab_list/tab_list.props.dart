// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a TabList.
enum ATabListVariant { neutral, info, success, warning, error }

/// Props for [ATabList].
class ATabListProps {
  /// Creates tablist props.
  const ATabListProps({
    this.label,
    this.description,
    this.variant = ATabListVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ATabListVariant variant;
}
