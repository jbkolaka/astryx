// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a AlertDialog.
enum AAlertDialogVariant { neutral, info, success, warning, error }

/// Props for [AAlertDialog].
class AAlertDialogProps {
  /// Creates alertdialog props.
  const AAlertDialogProps({
    this.label,
    this.description,
    this.variant = AAlertDialogVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AAlertDialogVariant variant;
}
