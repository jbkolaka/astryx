// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Timestamp.
enum ATimestampVariant { neutral, info, success, warning, error }

/// Props for [ATimestamp].
class ATimestampProps {
  /// Creates timestamp props.
  const ATimestampProps({
    this.label,
    this.description,
    this.variant = ATimestampVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ATimestampVariant variant;
}
