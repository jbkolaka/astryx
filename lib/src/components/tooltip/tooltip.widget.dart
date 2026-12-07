// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Tooltip;

import '../../themes/astryx_theme.dart';
import 'tooltip.props.dart';
import 'tooltip.styles.dart';

export 'tooltip.props.dart';

/// Astryx tooltip.
class ATooltip extends StatelessWidget {
  /// Creates a tooltip.
  const ATooltip({
    super.key,
    required this.label,
    required this.child,
    this.placement = ATooltipPlacement.top,
    this.waitDuration = const Duration(milliseconds: 200),
  });

  /// The tooltip text.
  final String label;

  /// The widget the tooltip describes.
  final Widget child;

  /// The preferred placement.
  final ATooltipPlacement placement;

  /// How long the pointer must rest before the tooltip shows.
  final Duration waitDuration;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    return Tooltip(
      message: label,
      waitDuration: waitDuration,
      preferBelow: placement == ATooltipPlacement.bottom,
      verticalOffset: 8,
      textStyle: aTooltipTextStyle(theme),
      decoration: aTooltipDecoration(theme),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: child,
    );
  }
}
