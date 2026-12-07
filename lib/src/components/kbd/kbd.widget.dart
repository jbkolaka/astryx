// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';
import 'kbd.styles.dart';

export 'kbd.props.dart';

/// Astryx keyboard shortcut display.
class AKbd extends StatelessWidget {
  /// Creates a keyboard shortcut.
  const AKbd(this.keys, {super.key, this.separator = '+', this.size = 12});

  /// The keys in the shortcut.
  final List<String> keys;

  /// The separator between keys.
  final String separator;

  /// The font size of each key cap.
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final palette = theme.palette;
    final children = <Widget>[];
    for (var i = 0; i < keys.length; i++) {
      if (i > 0) {
        children.add(
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: Text(
              separator,
              style: theme.typography.caption.copyWith(
                color: palette.textSecondary,
                fontSize: size,
              ),
            ),
          ),
        );
      }
      children.add(
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
          decoration: aKbdDecoration(
            palette.backgroundSurface,
            palette.borderControl,
            theme.radius.inner,
          ),
          child: Text(
            keys[i],
            style: theme.typography.code.copyWith(
              color: palette.textPrimary,
              fontSize: size,
              height: 1.3,
            ),
          ),
        ),
      );
    }
    return Semantics(
      label: keys.join(' '),
      child: Row(mainAxisSize: MainAxisSize.min, children: children),
    );
  }
}
