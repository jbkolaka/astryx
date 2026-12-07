// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import 'config.dart';
import 'css_grid.dart';
import 'mixins.dart';

/// A flexbox-style row built on top of the Astryx grid.
class AstryxFlexGrid extends StatelessWidget {
  /// Creates a flex grid.
  const AstryxFlexGrid({
    super.key,
    required this.children,
    this.gutter = AstryxGridConfig.gutter,
    this.wrap = true,
  });

  /// The columns.
  final List<AstryxColumn> children;

  /// The gap between children.
  final double gutter;

  /// Whether children wrap onto new rows.
  final bool wrap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final total = constraints.maxWidth;
        final childrenWidgets = <Widget>[
          for (final child in children)
            SizedBox(
              width: gridColumnWidth(
                totalWidth: total,
                span: child.span,
                gutter: gutter,
              ),
              child: child.child,
            ),
        ];
        return wrap
            ? Wrap(
                spacing: gutter,
                runSpacing: gutter,
                children: childrenWidgets,
              )
            : Row(
                spacing: gutter,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: childrenWidgets,
              );
      },
    );
  }
}

/// A simple flex row.
class AstryxRow extends StatelessWidget {
  /// Creates a row.
  const AstryxRow({
    super.key,
    required this.children,
    this.gutter = AstryxGridConfig.gutter,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.wrap = false,
  });

  /// The row children.
  final List<Widget> children;

  /// The gap between children.
  final double gutter;

  /// Cross-axis alignment.
  final CrossAxisAlignment crossAxisAlignment;

  /// Main-axis alignment.
  final MainAxisAlignment mainAxisAlignment;

  /// Whether children wrap.
  final bool wrap;

  @override
  Widget build(BuildContext context) {
    if (wrap) {
      return Wrap(spacing: gutter, runSpacing: gutter, children: children);
    }
    return Row(
      spacing: gutter,
      crossAxisAlignment: crossAxisAlignment,
      mainAxisAlignment: mainAxisAlignment,
      children: children,
    );
  }
}

/// A simple flex column.
class AstryxColumnLayout extends StatelessWidget {
  /// Creates a column.
  const AstryxColumnLayout({
    super.key,
    required this.children,
    this.gutter = 0,
    this.crossAxisAlignment = CrossAxisAlignment.stretch,
    this.mainAxisAlignment = MainAxisAlignment.start,
  });

  /// The column children.
  final List<Widget> children;

  /// The gap between children.
  final double gutter;

  /// Cross-axis alignment.
  final CrossAxisAlignment crossAxisAlignment;

  /// Main-axis alignment.
  final MainAxisAlignment mainAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: gutter,
      crossAxisAlignment: crossAxisAlignment,
      mainAxisAlignment: mainAxisAlignment,
      children: children,
    );
  }
}
