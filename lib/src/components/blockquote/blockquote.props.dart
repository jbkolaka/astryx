// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Blockquote.
enum ABlockquoteVariant { neutral, info, success, warning, error }

/// Props for [ABlockquote].
class ABlockquoteProps {
  /// Creates blockquote props.
  const ABlockquoteProps({
    this.label,
    this.description,
    this.variant = ABlockquoteVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ABlockquoteVariant variant;
}
