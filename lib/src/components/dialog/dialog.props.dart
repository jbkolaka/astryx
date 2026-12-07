// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Dialog.
enum ADialogVariant { neutral, info, success, warning, error }

/// Props for [ADialog].
class ADialogProps {
  /// Creates dialog props.
  const ADialogProps({
    this.label,
    this.description,
    this.variant = ADialogVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ADialogVariant variant;
}
