// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Popover.
enum APopoverVariant { neutral, info, success, warning, error }

/// Props for [APopover].
class APopoverProps {
  /// Creates popover props.
  const APopoverProps({
    this.label,
    this.description,
    this.variant = APopoverVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final APopoverVariant variant;
}
