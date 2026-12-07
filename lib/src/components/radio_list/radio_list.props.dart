// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a RadioList.
enum ARadioListVariant { neutral, info, success, warning, error }

/// Props for [ARadioList].
class ARadioListProps {
  /// Creates radiolist props.
  const ARadioListProps({
    this.label,
    this.description,
    this.variant = ARadioListVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ARadioListVariant variant;
}
