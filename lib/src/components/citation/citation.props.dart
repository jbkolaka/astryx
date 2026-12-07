// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Citation.
enum ACitationVariant { neutral, info, success, warning, error }

/// Props for [ACitation].
class ACitationProps {
  /// Creates citation props.
  const ACitationProps({
    this.label,
    this.description,
    this.variant = ACitationVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACitationVariant variant;
}
