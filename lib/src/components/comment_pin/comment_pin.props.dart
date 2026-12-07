// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a CommentPin.
enum ACommentPinVariant { neutral, info, success, warning, error }

/// Props for [ACommentPin].
class ACommentPinProps {
  /// Creates commentpin props.
  const ACommentPinProps({
    this.label,
    this.description,
    this.variant = ACommentPinVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACommentPinVariant variant;
}
