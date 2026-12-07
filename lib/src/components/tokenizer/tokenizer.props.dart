// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Tokenizer.
enum ATokenizerVariant { neutral, info, success, warning, error }

/// Props for [ATokenizer].
class ATokenizerProps {
  /// Creates tokenizer props.
  const ATokenizerProps({
    this.label,
    this.description,
    this.variant = ATokenizerVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ATokenizerVariant variant;
}
