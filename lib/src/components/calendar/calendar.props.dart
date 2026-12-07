// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a Calendar.
enum ACalendarVariant { neutral, info, success, warning, error }

/// Props for [ACalendar].
class ACalendarProps {
  /// Creates calendar props.
  const ACalendarProps({
    this.label,
    this.description,
    this.variant = ACalendarVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACalendarVariant variant;
}
