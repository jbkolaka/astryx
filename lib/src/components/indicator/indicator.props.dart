// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Indicator.
enum AIndicatorVariant { neutral, info, success, warning, error }

/// Props for [AIndicator].
class AIndicatorProps {
  /// Creates indicator props.
  const AIndicatorProps({
    this.label,
    this.description,
    this.variant = AIndicatorVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AIndicatorVariant variant;
}
