// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a CodeBlock.
enum ACodeBlockVariant { neutral, info, success, warning, error }

/// Props for [ACodeBlock].
class ACodeBlockProps {
  /// Creates codeblock props.
  const ACodeBlockProps({
    this.label,
    this.description,
    this.variant = ACodeBlockVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACodeBlockVariant variant;
}
