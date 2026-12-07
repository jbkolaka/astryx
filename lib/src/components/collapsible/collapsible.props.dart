// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Collapsible.
enum ACollapsibleVariant { neutral, info, success, warning, error }

/// Props for [ACollapsible].
class ACollapsibleProps {
  /// Creates collapsible props.
  const ACollapsibleProps({
    this.label,
    this.description,
    this.variant = ACollapsibleVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACollapsibleVariant variant;
}
