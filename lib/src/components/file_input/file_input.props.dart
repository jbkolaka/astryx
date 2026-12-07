// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a FileInput.
enum AFileInputVariant { neutral, info, success, warning, error }

/// Props for [AFileInput].
class AFileInputProps {
  /// Creates fileinput props.
  const AFileInputProps({
    this.label,
    this.description,
    this.variant = AFileInputVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AFileInputVariant variant;
}
