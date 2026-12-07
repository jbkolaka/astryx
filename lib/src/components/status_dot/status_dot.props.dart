// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a StatusDot.
enum AStatusDotVariant { neutral, info, success, warning, error }

/// Props for [AStatusDot].
class AStatusDotProps {
  /// Creates statusdot props.
  const AStatusDotProps({
    this.label,
    this.description,
    this.variant = AStatusDotVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AStatusDotVariant variant;
}
