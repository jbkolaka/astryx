// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show CircularProgressIndicator;

import '../../themes/astryx_theme.dart';
import '../internal/primitives.dart';
import '../tooltip/index.dart';

import 'button.props.dart';
import 'button.styles.dart';

export 'button.props.dart';

/// Astryx button.
///
/// Supports the primary, secondary, tertiary, ghost and destructive variants,
/// three sizes, an optional icon/end content, loading and expanded states.
class AButton extends StatelessWidget {
  /// Creates a button.
  const AButton({
    super.key,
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

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final enabled = !isDisabled && !isLoading && onPressed != null;

    final button = Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel ?? label,
      child: AInteractive(
        enabled: enabled,
        onPressed: onPressed,
        builder: (context, state, hovered, focused) {
          final colors = aButtonColors(theme, variant, state);
          final content = Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (isLoading) ...<Widget>[
                SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: colors.foreground,
                  ),
                ),
                SizedBox(width: aButtonGap(theme)),
              ] else if (icon != null) ...<Widget>[
                IconTheme.merge(
                  data: IconThemeData(
                    size: size == AButtonSize.sm ? 16 : 18,
                    color: colors.foreground,
                  ),
                  child: icon!,
                ),
                SizedBox(width: aButtonGap(theme)),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.typography.label.copyWith(
                    color: colors.foreground,
                    fontSize: aButtonLabelSize(size),
                    height: 1.2,
                  ),
                ),
              ),
              if (!isLoading && endContent != null) ...<Widget>[
                SizedBox(width: aButtonGap(theme)),
                IconTheme.merge(
                  data: IconThemeData(
                    size: size == AButtonSize.sm ? 16 : 18,
                    color: colors.foreground,
                  ),
                  child: endContent!,
                ),
              ],
            ],
          );

          final surface = AnimatedContainer(
            duration: theme.motion.fast,
            curve: theme.motion.curve,
            height: aButtonHeight(size),
            padding: EdgeInsets.symmetric(horizontal: aButtonPadding(size)),
            decoration: BoxDecoration(
              color: colors.background,
              borderRadius: theme.radius.elementRadius,
              border: colors.borderWidth == 0
                  ? null
                  : Border.all(color: colors.border, width: colors.borderWidth),
            ),
            child: content,
          );

          final sized = expand
              ? SizedBox(width: double.infinity, child: surface)
              : surface;

          return Opacity(
            opacity: enabled ? 1 : aButtonDisabledOpacity,
            child: sized,
          );
        },
      ),
    );

    if (tooltip == null) {
      return button;
    }
    return ATooltip(label: tooltip!, child: button);
  }
}
