// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../button/button.props.dart';

/// Props for [AIconButton].
class AIconButtonProps {
  /// Creates icon-button props.
  const AIconButtonProps({
    required this.icon,
    this.onPressed,
    this.variant = AButtonVariant.ghost,
    this.size = AButtonSize.md,
    this.isDisabled = false,
    this.isSelected = false,
    this.tooltip,
    this.semanticLabel,
  });

  /// The icon widget.
  final Widget icon;

  /// Called when the button is activated.
  final VoidCallback? onPressed;

  /// The visual variant.
  final AButtonVariant variant;

  /// The control size.
  final AButtonSize size;

  /// Whether the button is disabled.
  final bool isDisabled;

  /// Whether the button is selected.
  final bool isSelected;

  /// An optional tooltip label.
  final String? tooltip;

  /// An optional accessibility label.
  final String? semanticLabel;
}
