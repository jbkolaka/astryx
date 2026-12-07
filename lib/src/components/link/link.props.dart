// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// Props for [ALink].
class ALinkProps {
  /// Creates link props.
  const ALinkProps({
    required this.label,
    this.onTap,
    this.color,
    this.underline = false,
    this.external = false,
    this.semanticLabel,
  });

  /// The visible label.
  final String label;

  /// Called when the link is activated.
  final VoidCallback? onTap;

  /// An optional color override.
  final Color? color;

  /// Whether to underline the link at rest.
  final bool underline;

  /// Whether the link opens an external destination.
  final bool external;

  /// An accessibility label.
  final String? semanticLabel;
}
