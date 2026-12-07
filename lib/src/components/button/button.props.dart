// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// The visual style of a button.
enum AButtonVariant { primary, secondary, tertiary, ghost, destructive }

/// The size of a button.
enum AButtonSize { sm, md, lg }

/// Props for [AButton].
class AButtonProps {
  /// Creates button props.
  const AButtonProps({
    required this.label,
    this.onPressed,
    this.variant = AButtonVariant.primary,
    this.size = AButtonSize.md,
    this.isDisabled = false,
    this.isLoading = false,
    this.expand = false,
    this.icon,
    this.endContent,
    this.tooltip,
    this.semanticLabel,
  });

  /// The button label.
  final String label;

  /// Called when the button is activated.
  final VoidCallback? onPressed;

  /// The visual variant.
  final AButtonVariant variant;

  /// The control size.
  final AButtonSize size;

  /// Whether the button is disabled.
  final bool isDisabled;

  /// Whether the button is loading.
  final bool isLoading;

  /// Whether the button fills its parent's width.
  final bool expand;

  /// Optional leading content.
  final Widget? icon;

  /// Optional trailing content.
  final Widget? endContent;

  /// An optional tooltip label.
  final String? tooltip;

  /// An optional accessibility label.
  final String? semanticLabel;
}
