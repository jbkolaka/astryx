// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a InputGroup.
enum AInputGroupVariant { neutral, info, success, warning, error }

/// Props for [AInputGroup].
class AInputGroupProps {
  /// Creates inputgroup props.
  const AInputGroupProps({
    this.label,
    this.description,
    this.variant = AInputGroupVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AInputGroupVariant variant;
}
