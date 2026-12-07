// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Carousel.
enum ACarouselVariant { neutral, info, success, warning, error }

/// Props for [ACarousel].
class ACarouselProps {
  /// Creates carousel props.
  const ACarouselProps({
    this.label,
    this.description,
    this.variant = ACarouselVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACarouselVariant variant;
}
