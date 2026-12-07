// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Chat.
enum AChatVariant { neutral, info, success, warning, error }

/// Props for [AChat].
class AChatProps {
  /// Creates chat props.
  const AChatProps({
    this.label,
    this.description,
    this.variant = AChatVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AChatVariant variant;
}
