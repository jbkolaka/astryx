// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';
import '../button/button.props.dart';
import '../button/button.styles.dart';
import '../internal/primitives.dart';
import '../tooltip/index.dart';

import 'icon_button.styles.dart';

export 'icon_button.props.dart';

/// Astryx square icon button.
class AIconButton extends StatelessWidget {
  /// Creates an icon button.
  const AIconButton({
    super.key,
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

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final enabled = !isDisabled && onPressed != null;
    final control = aIconButtonSize(size);

    final button = Semantics(
      button: true,
      enabled: enabled,
      selected: isSelected,
      label: semanticLabel ?? tooltip,
      child: AInteractive(
        enabled: enabled,
        onPressed: onPressed,
        builder: (context, state, hovered, focused) {
          final colors = aIconButtonColors(
            theme,
            variant,
            state,
            selected: isSelected,
          );
          return AnimatedContainer(
            duration: theme.motion.fast,
            curve: theme.motion.curve,
            width: control,
            height: control,
            decoration: BoxDecoration(
              color: colors.background,
              borderRadius: theme.radius.elementRadius,
              border: colors.borderWidth == 0
                  ? null
                  : Border.all(color: colors.border, width: colors.borderWidth),
            ),
            child: Center(
              child: IconTheme.merge(
                data: IconThemeData(
                  size: aIconButtonGlyphSize(size),
                  color: colors.foreground,
                ),
                child: icon,
              ),
            ),
          );
        },
      ),
    );

    final sized = Opacity(
      opacity: enabled ? 1 : aButtonDisabledOpacity,
      child: button,
    );

    if (tooltip == null) {
      return sized;
    }
    return ATooltip(label: tooltip!, child: sized);
  }
}
