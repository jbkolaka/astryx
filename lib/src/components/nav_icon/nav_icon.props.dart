// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a NavIcon.
enum ANavIconVariant { neutral, info, success, warning, error }

/// Props for [ANavIcon].
class ANavIconProps {
  /// Creates navicon props.
  const ANavIconProps({
    this.label,
    this.description,
    this.variant = ANavIconVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ANavIconVariant variant;
}
