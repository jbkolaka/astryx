// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a AspectRatio.
enum AAspectRatioVariant { neutral, info, success, warning, error }

/// Props for [AAspectRatio].
class AAspectRatioProps {
  /// Creates aspectratio props.
  const AAspectRatioProps({
    this.label,
    this.description,
    this.variant = AAspectRatioVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AAspectRatioVariant variant;
}
