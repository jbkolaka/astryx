// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../layout/index.dart';
import '../../shared/design_tokens.dart';
import '../../themes/astryx_theme_data.dart';

export '../../shared/design_tokens.dart';

/// The semantic text roles exposed by an Astryx theme.
enum AstryxTextRole {
  display1,
  display2,
  display3,
  display4,
  display5,
  heading1,
  heading2,
  heading3,
  heading4,
  heading5,
  heading6,
  body,
  bodyLarge,
  bodySmall,
  label,
  labelSmall,
  caption,
  code,
}

/// Resolves a [TextStyle] for [role] from [theme].
TextStyle textStyleFor(AstryxThemeData theme, AstryxTextRole role) {
  final typography = theme.typography;
  return switch (role) {
    AstryxTextRole.display1 => typography.display1,
    AstryxTextRole.display2 => typography.display2,
    AstryxTextRole.display3 => typography.display3,
    AstryxTextRole.display4 => typography.display4,
    AstryxTextRole.display5 => typography.display5,
    AstryxTextRole.heading1 => typography.heading1,
    AstryxTextRole.heading2 => typography.heading2,
    AstryxTextRole.heading3 => typography.heading3,
    AstryxTextRole.heading4 => typography.heading4,
    AstryxTextRole.heading5 => typography.heading5,
    AstryxTextRole.heading6 => typography.heading6,
    AstryxTextRole.body => typography.body,
    AstryxTextRole.bodyLarge => typography.bodyLarge,
    AstryxTextRole.bodySmall => typography.bodySmall,
    AstryxTextRole.label => typography.label,
    AstryxTextRole.labelSmall => typography.labelSmall,
    AstryxTextRole.caption => typography.caption,
    AstryxTextRole.code => typography.code,
  };
}

/// The default body text color.
Color textColorFor(
  AstryxThemeData theme, {
  bool disabled = false,
  bool secondary = false,
  bool placeholder = false,
  bool accent = false,
  bool danger = false,
  bool inverse = false,
  Color? inherit,
}) {
  if (inherit != null) {
    return inherit;
  }
  if (disabled) {
    return theme.palette.textDisabled;
  }
  if (danger) {
    return theme.palette.textError;
  }
  if (accent) {
    return theme.palette.accent;
  }
  if (inverse) {
    return theme.isDark ? theme.palette.onLight : theme.palette.onDark;
  }
  if (placeholder) {
    return theme.palette.textSecondary;
  }
  if (secondary) {
    return theme.palette.textSecondary;
  }
  return theme.palette.textPrimary;
}

/// Blends a translucent overlay over [base].
Color blendOver(Color base, Color overlay) => Color.alphaBlend(overlay, base);

/// The fill for a control in the given state.
Color controlFillFor(
  AstryxThemeData theme, {
  bool disabled = false,
  bool hovered = false,
  bool pressed = false,
  bool selected = false,
  bool danger = false,
  bool subtle = false,
}) {
  final palette = theme.palette;
  if (disabled) {
    return blendOver(palette.backgroundSurface, palette.overlayHover);
  }
  if (danger) {
    return palette.error;
  }
  if (subtle) {
    final base = palette.backgroundSurface;
    if (pressed) {
      return blendOver(base, palette.overlayPressed);
    }
    if (hovered) {
      return blendOver(base, palette.overlayHover);
    }
    return base;
  }
  if (selected) {
    return palette.backgroundInverted;
  }
  return palette.accent;
}

/// The standard border for a control.
Color controlBorderFor(
  AstryxThemeData theme, {
  bool disabled = false,
  bool focused = false,
  bool danger = false,
  bool subtle = false,
  bool emphasized = false,
}) {
  final palette = theme.palette;
  if (disabled) {
    return palette.border;
  }
  if (danger) {
    return palette.error;
  }
  if (focused) {
    return palette.accent;
  }
  if (emphasized) {
    return palette.borderEmphasized;
  }
  if (subtle) {
    return palette.border;
  }
  return palette.borderControl;
}

/// Padding for a control of [size].
EdgeInsets controlPadding(AstryxSize size) => switch (size) {
  AstryxSize.sm => const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
  AstryxSize.md => const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
  AstryxSize.lg => const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
  AstryxSize.xl => const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
};

/// The height of a control of [size].
double controlHeight(AstryxSize size) => sizes[size] ?? sizeMd;

/// The gap between inline control content.
double controlGap(AstryxSpacing spacing) => spacing.s2;

/// A focus ring color.
Color focusRingFor(AstryxThemeData theme) => theme.palette.accent;

/// Wraps [child] in a focusable press target with hover and keyboard states.
class AInteractive extends StatefulWidget {
  /// Creates an interactive wrapper.
  const AInteractive({
    super.key,
    required this.builder,
    this.onPressed,
    this.enabled = true,
    this.focusNode,
    this.cursor = SystemMouseCursors.click,
  });

  /// Builds the child from the current state.
  final Widget Function(
    BuildContext context,
    AWidgetState state,
    bool hovered,
    bool focused,
  )
  builder;

  /// Called on tap or keyboard activation.
  final VoidCallback? onPressed;

  /// Whether the target can be activated.
  final bool enabled;

  /// An optional focus node.
  final FocusNode? focusNode;

  /// The mouse cursor.
  final MouseCursor cursor;

  @override
  State<AInteractive> createState() => _AInteractiveState();
}

class _AInteractiveState extends State<AInteractive> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  bool get _enabled => widget.enabled && widget.onPressed != null;

  void _activate() {
    if (_enabled) {
      widget.onPressed?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = resolveWidgetState(
      enabled: _enabled,
      hovered: _hovered,
      focused: _focused,
      pressed: _pressed,
    );
    return FocusableActionDetector(
      focusNode: widget.focusNode,
      enabled: _enabled,
      mouseCursor: _enabled ? widget.cursor : SystemMouseCursors.basic,
      onShowHoverHighlight: (value) => setState(() => _hovered = value),
      onShowFocusHighlight: (value) => setState(() => _focused = value),
      actions: <Type, Action<Intent>>{
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            _activate();
            return null;
          },
        ),
      },
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: _enabled ? (_) => setState(() => _pressed = true) : null,
          onTapCancel: _enabled ? () => setState(() => _pressed = false) : null,
          onTapUp: _enabled
              ? (_) {
                  setState(() => _pressed = false);
                  _activate();
                }
              : null,
          onTap: _enabled ? _activate : null,
          child: widget.builder(context, state, _hovered, _focused),
        ),
      ),
    );
  }
}
