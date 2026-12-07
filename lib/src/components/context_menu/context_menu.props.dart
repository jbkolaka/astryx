// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a ContextMenu.
enum AContextMenuVariant { neutral, info, success, warning, error }

/// Props for [AContextMenu].
class AContextMenuProps {
  /// Creates contextmenu props.
  const AContextMenuProps({
    this.label,
    this.description,
    this.variant = AContextMenuVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AContextMenuVariant variant;
}
