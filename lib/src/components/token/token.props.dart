// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Token.
enum ATokenVariant { neutral, info, success, warning, error }

/// Props for [AToken].
class ATokenProps {
  /// Creates token props.
  const ATokenProps({
    this.label,
    this.description,
    this.variant = ATokenVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ATokenVariant variant;
}
