// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a DropdownMenu.
enum ADropdownMenuVariant { neutral, info, success, warning, error }

/// Props for [ADropdownMenu].
class ADropdownMenuProps {
  /// Creates dropdownmenu props.
  const ADropdownMenuProps({
    this.label,
    this.description,
    this.variant = ADropdownMenuVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ADropdownMenuVariant variant;
}
