// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Drawer.
enum ADrawerVariant { neutral, info, success, warning, error }

/// Props for [ADrawer].
class ADrawerProps {
  /// Creates drawer props.
  const ADrawerProps({
    this.label,
    this.description,
    this.variant = ADrawerVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ADrawerVariant variant;
}
