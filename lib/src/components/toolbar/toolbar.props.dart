// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Toolbar.
enum AToolbarVariant { neutral, info, success, warning, error }

/// Props for [AToolbar].
class AToolbarProps {
  /// Creates toolbar props.
  const AToolbarProps({
    this.label,
    this.description,
    this.variant = AToolbarVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AToolbarVariant variant;
}
