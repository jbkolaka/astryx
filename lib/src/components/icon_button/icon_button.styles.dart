// Copyright (c) Meta Platforms, Inc. and affiliates.

import '../../shared/design_tokens.dart';
import '../../themes/astryx_theme_data.dart';
import '../button/button.props.dart';
import '../button/button.styles.dart';

/// Resolves the square size of an icon button.
double aIconButtonSize(AButtonSize size) => switch (size) {
  AButtonSize.sm => 32,
  AButtonSize.md => 40,
  AButtonSize.lg => 48,
};

/// Resolves the icon size of an icon button.
double aIconButtonGlyphSize(AButtonSize size) => switch (size) {
  AButtonSize.sm => 16,
  AButtonSize.md => 18,
  AButtonSize.lg => 20,
};

/// Resolves the icon-button colors, treating selection as primary.
AButtonColors aIconButtonColors(
  AstryxThemeData theme,
  AButtonVariant variant,
  AWidgetState state, {
  bool selected = false,
}) {
  if (selected && state != AWidgetState.disabled) {
    return aButtonColors(theme, AButtonVariant.secondary, AWidgetState.focused);
  }
  return aButtonColors(theme, variant, state);
}
