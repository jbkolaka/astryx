// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Banner.
enum ABannerVariant { neutral, info, success, warning, error }

/// Props for [ABanner].
class ABannerProps {
  /// Creates banner props.
  const ABannerProps({
    this.label,
    this.description,
    this.variant = ABannerVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ABannerVariant variant;
}
