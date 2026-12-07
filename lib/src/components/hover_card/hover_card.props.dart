// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a HoverCard.
enum AHoverCardVariant { neutral, info, success, warning, error }

/// Props for [AHoverCard].
class AHoverCardProps {
  /// Creates hovercard props.
  const AHoverCardProps({
    this.label,
    this.description,
    this.variant = AHoverCardVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AHoverCardVariant variant;
}
