// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a FormLayout.
enum AFormLayoutVariant { neutral, info, success, warning, error }

/// Props for [AFormLayout].
class AFormLayoutProps {
  /// Creates formlayout props.
  const AFormLayoutProps({
    this.label,
    this.description,
    this.variant = AFormLayoutVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AFormLayoutVariant variant;
}
