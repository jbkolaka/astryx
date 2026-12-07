// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Typeahead.
enum ATypeaheadVariant { neutral, info, success, warning, error }

/// Props for [ATypeahead].
class ATypeaheadProps {
  /// Creates typeahead props.
  const ATypeaheadProps({
    this.label,
    this.description,
    this.variant = ATypeaheadVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ATypeaheadVariant variant;
}
