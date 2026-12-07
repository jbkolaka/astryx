// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Swipe.
enum ASwipeVariant { neutral, info, success, warning, error }

/// Props for [ASwipe].
class ASwipeProps {
  /// Creates swipe props.
  const ASwipeProps({
    this.label,
    this.description,
    this.variant = ASwipeVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ASwipeVariant variant;
}
