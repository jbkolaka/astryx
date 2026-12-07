// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a EmptyState.
enum AEmptyStateVariant { neutral, info, success, warning, error }

/// Props for [AEmptyState].
class AEmptyStateProps {
  /// Creates emptystate props.
  const AEmptyStateProps({
    this.label,
    this.description,
    this.variant = AEmptyStateVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AEmptyStateVariant variant;
}
