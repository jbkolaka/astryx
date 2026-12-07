// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a DateTimeInput.
enum ADateTimeInputVariant { neutral, info, success, warning, error }

/// Props for [ADateTimeInput].
class ADateTimeInputProps {
  /// Creates datetimeinput props.
  const ADateTimeInputProps({
    this.label,
    this.description,
    this.variant = ADateTimeInputVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ADateTimeInputVariant variant;
}
