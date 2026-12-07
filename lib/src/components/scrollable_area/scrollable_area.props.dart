// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a ScrollableArea.
enum AScrollableAreaVariant { neutral, info, success, warning, error }

/// Props for [AScrollableArea].
class AScrollableAreaProps {
  /// Creates scrollablearea props.
  const AScrollableAreaProps({
    this.label,
    this.description,
    this.variant = AScrollableAreaVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AScrollableAreaVariant variant;
}
