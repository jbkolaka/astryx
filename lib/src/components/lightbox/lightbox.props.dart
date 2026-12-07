// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Lightbox.
enum ALightboxVariant { neutral, info, success, warning, error }

/// Props for [ALightbox].
class ALightboxProps {
  /// Creates lightbox props.
  const ALightboxProps({
    this.label,
    this.description,
    this.variant = ALightboxVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ALightboxVariant variant;
}
