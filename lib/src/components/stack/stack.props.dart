// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Stack.
enum AStackVariant { neutral, info, success, warning, error }

/// Props for [AStack].
class AStackProps {
  /// Creates stack props.
  const AStackProps({
    this.label,
    this.description,
    this.variant = AStackVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AStackVariant variant;
}
