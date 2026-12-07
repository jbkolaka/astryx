// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a MoreMenu.
enum AMoreMenuVariant { neutral, info, success, warning, error }

/// Props for [AMoreMenu].
class AMoreMenuProps {
  /// Creates moremenu props.
  const AMoreMenuProps({
    this.label,
    this.description,
    this.variant = AMoreMenuVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AMoreMenuVariant variant;
}
