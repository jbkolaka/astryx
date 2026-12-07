// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Timer.
enum ATimerVariant { neutral, info, success, warning, error }

/// Props for [ATimer].
class ATimerProps {
  /// Creates timer props.
  const ATimerProps({
    this.label,
    this.description,
    this.variant = ATimerVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ATimerVariant variant;
}
