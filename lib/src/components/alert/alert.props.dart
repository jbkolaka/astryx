// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Alert.
enum AAlertVariant { neutral, info, success, warning, error }

/// Props for [AAlert].
class AAlertProps {
  /// Creates alert props.
  const AAlertProps({
    this.label,
    this.description,
    this.variant = AAlertVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AAlertVariant variant;
}
