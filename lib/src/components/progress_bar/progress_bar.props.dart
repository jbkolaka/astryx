// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a ProgressBar.
enum AProgressBarVariant { neutral, info, success, warning, error }

/// Props for [AProgressBar].
class AProgressBarProps {
  /// Creates progressbar props.
  const AProgressBarProps({
    this.label,
    this.description,
    this.variant = AProgressBarVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AProgressBarVariant variant;
}
