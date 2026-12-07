// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// The semantic color of a badge.
enum ABadgeVariant {
  neutral,
  info,
  success,
  warning,
  error,
  blue,
  cyan,
  green,
  orange,
  pink,
  purple,
  red,
  teal,
  yellow,
}

/// Props for [ABadge].
class ABadgeProps {
  /// Creates badge props.
  const ABadgeProps({
    this.label,
    this.variant = ABadgeVariant.neutral,
    this.dot = false,
    this.icon,
  });

  /// The badge label.
  final String? label;

  /// The semantic color.
  final ABadgeVariant variant;

  /// Whether to render a status dot before the label.
  final bool dot;

  /// Optional leading content.
  final Widget? icon;
}
