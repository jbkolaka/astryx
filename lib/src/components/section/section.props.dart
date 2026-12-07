// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// The visual style of a section.
enum ASectionVariant { section, transparent, muted }

/// Props for [ASection].
class ASectionProps {
  /// Creates section props.
  const ASectionProps({
    this.title,
    this.description,
    this.trailing,
    this.child,
    this.variant = ASectionVariant.section,
    this.padding = const EdgeInsets.all(16),
  });

  /// An optional section heading.
  final String? title;

  /// Optional supporting copy.
  final String? description;

  /// Optional trailing content beside the heading.
  final Widget? trailing;

  /// The section content.
  final Widget? child;

  /// The visual variant.
  final ASectionVariant variant;

  /// The inner padding.
  final EdgeInsetsGeometry padding;
}
