// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Markdown.
enum AMarkdownVariant { neutral, info, success, warning, error }

/// Props for [AMarkdown].
class AMarkdownProps {
  /// Creates markdown props.
  const AMarkdownProps({
    this.label,
    this.description,
    this.variant = AMarkdownVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AMarkdownVariant variant;
}
