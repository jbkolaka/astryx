// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Selector.
enum ASelectorVariant { neutral, info, success, warning, error }

/// Props for [ASelector].
class ASelectorProps {
  /// Creates selector props.
  const ASelectorProps({
    this.label,
    this.description,
    this.variant = ASelectorVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ASelectorVariant variant;
}
