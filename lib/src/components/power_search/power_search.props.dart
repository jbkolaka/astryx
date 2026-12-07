// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a PowerSearch.
enum APowerSearchVariant { neutral, info, success, warning, error }

/// Props for [APowerSearch].
class APowerSearchProps {
  /// Creates powersearch props.
  const APowerSearchProps({
    this.label,
    this.description,
    this.variant = APowerSearchVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final APowerSearchVariant variant;
}
