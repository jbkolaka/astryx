// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a TransferList.
enum ATransferListVariant { neutral, info, success, warning, error }

/// Props for [ATransferList].
class ATransferListProps {
  /// Creates transferlist props.
  const ATransferListProps({
    this.label,
    this.description,
    this.variant = ATransferListVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ATransferListVariant variant;
}
