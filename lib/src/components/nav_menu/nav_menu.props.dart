// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a NavMenu.
enum ANavMenuVariant { neutral, info, success, warning, error }

/// Props for [ANavMenu].
class ANavMenuProps {
  /// Creates navmenu props.
  const ANavMenuProps({
    this.label,
    this.description,
    this.variant = ANavMenuVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ANavMenuVariant variant;
}
