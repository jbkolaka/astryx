// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Overlay.
enum AOverlayVariant { neutral, info, success, warning, error }

/// Props for [AOverlay].
class AOverlayProps {
  /// Creates overlay props.
  const AOverlayProps({
    this.label,
    this.description,
    this.variant = AOverlayVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AOverlayVariant variant;
}
