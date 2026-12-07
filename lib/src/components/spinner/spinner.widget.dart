// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show CircularProgressIndicator;

import '../../themes/astryx_theme.dart';
import 'spinner.props.dart';
import 'spinner.styles.dart';

export 'spinner.props.dart';

/// Astryx loading spinner.
class ASpinner extends StatelessWidget {
  /// Creates a spinner.
  const ASpinner({
    super.key,
    this.size = 16,
    this.shade = ASpinnerShade.accent,
    this.semanticLabel,
  });

  /// The diameter in logical pixels.
  final double size;

  /// The spinner color role.
  final ASpinnerShade shade;

  /// An accessibility label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    return Semantics(
      label: semanticLabel ?? 'Loading',
      child: SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          strokeWidth: size <= 16 ? 2 : 3,
          color: aSpinnerColor(theme, shade),
        ),
      ),
    );
  }
}
