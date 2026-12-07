// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Thumbnail.
enum AThumbnailVariant { neutral, info, success, warning, error }

/// Props for [AThumbnail].
class AThumbnailProps {
  /// Creates thumbnail props.
  const AThumbnailProps({
    this.label,
    this.description,
    this.variant = AThumbnailVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AThumbnailVariant variant;
}
