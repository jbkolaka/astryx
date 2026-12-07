// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a InfoTip.
enum AInfoTipVariant { neutral, info, success, warning, error }

/// Props for [AInfoTip].
class AInfoTipProps {
  /// Creates infotip props.
  const AInfoTipProps({
    this.label,
    this.description,
    this.variant = AInfoTipVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AInfoTipVariant variant;
}
