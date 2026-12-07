// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';
import 'icon.styles.dart';

export 'icon.props.dart';

/// Astryx icon.
///
/// Astryx's web icon set is distributed as SVG components; the Flutter port
/// accepts any [IconData] (including Material icons) and resolves its default
/// color from the active theme.
class AIcon extends StatelessWidget {
  /// Creates an icon.
  const AIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
  });

  /// The icon glyph.
  final IconData icon;

  /// The icon size in logical pixels.
  final double? size;

  /// An optional color override.
  final Color? color;

  /// An accessibility label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    return Icon(
      icon,
      size: aIconSize(size),
      color: color ?? aIconColor(theme),
      semanticLabel: semanticLabel,
    );
  }
}
