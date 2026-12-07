// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The orientation of a divider.
enum ADividerOrientation { horizontal, vertical }

/// The visual weight of a divider.
enum ADividerVariant { subtle, strong }

/// Props for [ADivider].
class ADividerProps {
  /// Creates divider props.
  const ADividerProps({
    this.orientation = ADividerOrientation.horizontal,
    this.variant = ADividerVariant.subtle,
    this.inset = 0,
  });

  /// The divider orientation.
  final ADividerOrientation orientation;

  /// The visual weight.
  final ADividerVariant variant;

  /// Inset from the leading and trailing edges.
  final double inset;
}
