// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The preferred placement of a tooltip.
enum ATooltipPlacement { top, bottom, left, right }

/// Props for [ATooltip].
class ATooltipProps {
  /// Creates tooltip props.
  const ATooltipProps({
    required this.label,
    this.placement = ATooltipPlacement.top,
    this.waitDuration = const Duration(milliseconds: 200),
  });

  /// The tooltip text.
  final String label;

  /// The preferred placement.
  final ATooltipPlacement placement;

  /// How long the pointer must rest before the tooltip shows.
  final Duration waitDuration;
}
