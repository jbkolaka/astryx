// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import 'astryx_theme.dart';
import 'astryx_theme_data.dart';

/// A contextual surface layer, mirroring Carbon's layer model.
///
/// Astryx exposes several background tokens — body, surface, card, popover — and
/// components need to pick the right one for where they sit. [AstryxLayer] makes
/// that choice contextual: a card nested inside another card resolves the next
/// surface without hard-coding a token.
enum AstryxLayerLevel {
  /// The page background, using `background-body`.
  base,

  /// A raised surface such as a card, using `background-card`.
  raised,

  /// A transient surface such as a popover or menu, using
  /// `background-popover`.
  overlay,
}

/// The resolved colors for a given [AstryxLayerLevel].
@immutable
class AstryxLayerColors {
  /// Creates a layer color set.
  const AstryxLayerColors({
    required this.background,
    required this.backgroundHover,
    required this.backgroundPressed,
    required this.border,
    required this.borderEmphasized,
    required this.textPrimary,
    required this.textSecondary,
    required this.iconPrimary,
    required this.iconSecondary,
  });

  /// Resolves the colors for [level] from [palette].
  factory AstryxLayerColors.resolve(
    AstryxPalette palette,
    AstryxLayerLevel level,
  ) {
    final background = switch (level) {
      AstryxLayerLevel.base => palette.backgroundBody,
      AstryxLayerLevel.raised => palette.backgroundCard,
      AstryxLayerLevel.overlay => palette.backgroundPopover,
    };
    return AstryxLayerColors(
      background: background,
      backgroundHover: palette.overlayHover,
      backgroundPressed: palette.overlayPressed,
      border: level == AstryxLayerLevel.overlay
          ? palette.borderEmphasized
          : palette.border,
      borderEmphasized: palette.borderEmphasized,
      textPrimary: palette.textPrimary,
      textSecondary: palette.textSecondary,
      iconPrimary: palette.iconPrimary,
      iconSecondary: palette.iconSecondary,
    );
  }

  /// The layer's base fill.
  final Color background;

  /// The fill to paint over [background] on hover.
  final Color backgroundHover;

  /// The fill to paint over [background] while pressed.
  final Color backgroundPressed;

  /// The default border color.
  final Color border;

  /// The emphasized border color.
  final Color borderEmphasized;

  /// Primary text on this layer.
  final Color textPrimary;

  /// Secondary text on this layer.
  final Color textSecondary;

  /// Primary icon on this layer.
  final Color iconPrimary;

  /// Secondary icon on this layer.
  final Color iconSecondary;

  /// Linearly interpolates between two layer color sets.
  static AstryxLayerColors lerp(
    AstryxLayerColors a,
    AstryxLayerColors b,
    double t,
  ) {
    Color c(Color x, Color y) => Color.lerp(x, y, t)!;
    return AstryxLayerColors(
      background: c(a.background, b.background),
      backgroundHover: c(a.backgroundHover, b.backgroundHover),
      backgroundPressed: c(a.backgroundPressed, b.backgroundPressed),
      border: c(a.border, b.border),
      borderEmphasized: c(a.borderEmphasized, b.borderEmphasized),
      textPrimary: c(a.textPrimary, b.textPrimary),
      textSecondary: c(a.textSecondary, b.textSecondary),
      iconPrimary: c(a.iconPrimary, b.iconPrimary),
      iconSecondary: c(a.iconSecondary, b.iconSecondary),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AstryxLayerColors &&
      other.background == background &&
      other.backgroundHover == backgroundHover &&
      other.backgroundPressed == backgroundPressed &&
      other.border == border &&
      other.borderEmphasized == borderEmphasized &&
      other.textPrimary == textPrimary &&
      other.textSecondary == textSecondary &&
      other.iconPrimary == iconPrimary &&
      other.iconSecondary == iconSecondary;

  @override
  int get hashCode => Object.hash(
    background,
    backgroundHover,
    backgroundPressed,
    border,
    borderEmphasized,
    textPrimary,
    textSecondary,
    iconPrimary,
    iconSecondary,
  );
}

/// Marks a subtree as living on a particular [AstryxLayerLevel].
class AstryxLayer extends InheritedWidget {
  /// Creates a layer scope.
  const AstryxLayer({
    super.key,
    this.level = AstryxLayerLevel.base,
    required super.child,
  });

  /// The layer this subtree is painted on.
  final AstryxLayerLevel level;

  /// The nearest layer level, defaulting to [AstryxLayerLevel.base].
  static AstryxLayerLevel of(BuildContext context) =>
      maybeOf(context) ?? AstryxLayerLevel.base;

  /// The nearest layer level, or `null` when there is no [AstryxLayer] ancestor.
  static AstryxLayerLevel? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AstryxLayer>()?.level;

  @override
  bool updateShouldNotify(AstryxLayer oldWidget) => level != oldWidget.level;
}

/// Layer-aware helpers for [AstryxThemeData] and [BuildContext].
extension AstryxLayerTheme on AstryxThemeData {
  /// Resolves the colors for [level] from this theme's palette.
  AstryxLayerColors layer(AstryxLayerLevel level) =>
      AstryxLayerColors.resolve(palette, level);
}

/// Layer-aware helpers for [BuildContext].
extension AstryxLayerContext on BuildContext {
  /// The nearest layer level.
  AstryxLayerLevel get astryxLayer => AstryxLayer.of(this);

  /// The colors for the nearest layer in the nearest Astryx theme.
  AstryxLayerColors get astryxLayerColors =>
      AstryxTheme.of(this).layer(astryxLayer);
}
