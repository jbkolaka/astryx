// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../layout/breakpoint.dart';
import 'config.dart';
import 'mixins.dart';

/// A responsive 12-column grid for arbitrary widgets.
///
/// Mirrors Carbon's `CCssGrid`, but uses Astryx's breakpoints and 12-column
/// default. Wrap children in [AstryxColumn] to give them a span.
class AstryxCssGrid extends StatelessWidget {
  /// Creates a grid.
  const AstryxCssGrid({
    super.key,
    required this.children,
    this.columns = AstryxGridConfig.columns,
    this.gutter = AstryxGridConfig.gutter,
    this.padding,
    this.fullWidth = false,
  });

  /// The columns to place.
  final List<AstryxColumn> children;

  /// The number of columns at the widest breakpoint.
  final int columns;

  /// The gutter between columns and rows.
  final double gutter;

  /// Optional outer padding. Defaults to the breakpoint margin.
  final EdgeInsetsGeometry? padding;

  /// Whether the grid should fill its parent instead of centering a max width.
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final breakpoint = AstryxBreakpoint.of(width);
    final breakpointColumns = gridColumnsForBreakpoint(breakpoint.name);
    final effectiveColumns = fullWidth
        ? columns
        : (columns < breakpointColumns ? columns : breakpointColumns);
    final margin = gridMarginForBreakpoint(breakpoint.name);

    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth;
        final contentWidth = available - margin * 2;
        final columnsToUse = available >= 1024
            ? effectiveColumns
            : breakpointColumns;
        final columnWidth = contentWidth > 0
            ? (contentWidth - gutter * (columnsToUse - 1)) / columnsToUse
            : 0.0;

        return Padding(
          padding: padding ?? EdgeInsets.symmetric(horizontal: margin),
          child: Wrap(
            spacing: gutter,
            runSpacing: gutter,
            children: <Widget>[
              for (final child in children)
                SizedBox(
                  width: _spanWidth(
                    child,
                    breakpoint,
                    columnsToUse,
                    columnWidth,
                    gutter,
                  ),
                  child: child.child,
                ),
            ],
          ),
        );
      },
    );
  }

  double _spanWidth(
    AstryxColumn column,
    AstryxBreakpoint breakpoint,
    int columns,
    double columnWidth,
    double gutter,
  ) {
    final span = column.spanFor(breakpoint.name).clamp(1, columns);
    if (columns <= 0) {
      return columnWidth;
    }
    return columnWidth * span + gutter * (span - 1);
  }
}

/// A responsive grid cell.
class AstryxColumn extends StatelessWidget {
  /// Creates a column.
  const AstryxColumn({
    super.key,
    required this.child,
    this.span = 12,
    this.sm,
    this.md,
    this.lg,
    this.xl,
    this.max,
  });

  /// The cell content.
  final Widget child;

  /// The default span.
  final int span;

  /// Span at `sm`.
  final int? sm;

  /// Span at `md`.
  final int? md;

  /// Span at `lg`.
  final int? lg;

  /// Span at `xl`.
  final int? xl;

  /// Span at `max`.
  final int? max;

  /// Resolves the span for [breakpoint].
  int spanFor(String breakpoint) => switch (breakpoint) {
    'max' => max ?? xl ?? lg ?? md ?? sm ?? span,
    'xl' => xl ?? lg ?? md ?? sm ?? span,
    'lg' => lg ?? md ?? sm ?? span,
    'md' => md ?? sm ?? span,
    _ => sm ?? span,
  };

  @override
  Widget build(BuildContext context) => child;
}
