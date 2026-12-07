// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Toast.
enum AToastVariant { neutral, info, success, warning, error }

/// Props for [AToast].
class AToastProps {
  /// Creates toast props.
  const AToastProps({
    this.label,
    this.description,
    this.variant = AToastVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AToastVariant variant;
}
