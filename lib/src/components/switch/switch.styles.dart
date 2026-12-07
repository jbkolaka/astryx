import 'package:flutter/widgets.dart';

import '../../shared/design_tokens.dart';
import '../../themes/astryx_theme_data.dart';

/// The resolved colors of a switch state.
@immutable
class ASwitchColors {
  /// Creates a color set.
  const ASwitchColors({
    required this.track,
    required this.thumb,
    required this.border,
  });

  /// The track color.
  final Color track;

  /// The thumb color.
  final Color thumb;

  /// The track border color.
  final Color border;
}

/// Resolves the switch colors for [state].
ASwitchColors aSwitchColors(AstryxThemeData theme, AWidgetState state) {
  final palette = theme.palette;
  final checked = state == AWidgetState.selected;
  final disabled = state == AWidgetState.disabled;

  return ASwitchColors(
    track: disabled
        ? palette.backgroundMuted
        : checked
        ? palette.accent
        : palette.backgroundMuted,
    thumb: disabled
        ? palette.textDisabled
        : checked
        ? palette.onAccent
        : palette.textPrimary,
    border: disabled ? palette.border : palette.borderControl,
  );
}
