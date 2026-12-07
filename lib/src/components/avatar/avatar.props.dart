// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Avatar.
enum AAvatarVariant { neutral, info, success, warning, error }

/// Props for [AAvatar].
class AAvatarProps {
  /// Creates avatar props.
  const AAvatarProps({
    this.label,
    this.description,
    this.variant = AAvatarVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AAvatarVariant variant;
}
