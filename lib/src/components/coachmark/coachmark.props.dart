// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Coachmark.
enum ACoachmarkVariant { neutral, info, success, warning, error }

/// Props for [ACoachmark].
class ACoachmarkProps {
  /// Creates coachmark props.
  const ACoachmarkProps({
    this.label,
    this.description,
    this.variant = ACoachmarkVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACoachmarkVariant variant;
}
