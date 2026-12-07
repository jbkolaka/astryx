// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a BottomSheet.
enum ABottomSheetVariant { neutral, info, success, warning, error }

/// Props for [ABottomSheet].
class ABottomSheetProps {
  /// Creates bottomsheet props.
  const ABottomSheetProps({
    this.label,
    this.description,
    this.variant = ABottomSheetVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ABottomSheetVariant variant;
}
