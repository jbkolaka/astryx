// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a AvatarGroup.
enum AAvatarGroupVariant { neutral, info, success, warning, error }

/// Props for [AAvatarGroup].
class AAvatarGroupProps {
  /// Creates avatargroup props.
  const AAvatarGroupProps({
    this.label,
    this.description,
    this.variant = AAvatarGroupVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AAvatarGroupVariant variant;
}
