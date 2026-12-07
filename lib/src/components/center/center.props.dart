// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Center.
enum ACenterVariant { neutral, info, success, warning, error }

/// Props for [ACenter].
class ACenterProps {
  /// Creates center props.
  const ACenterProps({
    this.label,
    this.description,
    this.variant = ACenterVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACenterVariant variant;
}
