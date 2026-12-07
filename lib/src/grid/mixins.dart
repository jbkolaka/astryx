// Copyright (c) Meta Platforms, Inc. and affiliates.

/// Grid math helpers.
library;

import 'config.dart';

/// The gutter to use for the requested density.
double gridGutter({bool condensed = false, bool narrow = false}) {
  if (condensed) {
    return AstryxGridConfig.gutterCondensed;
  }
  if (narrow) {
    return AstryxGridConfig.gutter / 2;
  }
  return AstryxGridConfig.gutter;
}

/// The outer margin for [breakpoint].
double gridMarginForBreakpoint(String breakpoint) =>
    AstryxGridConfig.breakpoints[breakpoint]?.margin ?? 0;

/// The column count for [breakpoint].
int gridColumnsForBreakpoint(String breakpoint) =>
    AstryxGridConfig.breakpoints[breakpoint]?.columns ??
    AstryxGridConfig.columns;

/// The width of a [span]-column cell in a [columns]-column grid.
double gridColumnWidth({
  required double totalWidth,
  required int span,
  int columns = AstryxGridConfig.columns,
  double gutter = AstryxGridConfig.gutter,
}) {
  if (columns <= 0) {
    return totalWidth;
  }
  final clamped = span.clamp(0, columns);
  final column = (totalWidth - gutter * (columns - 1)) / columns;
  return column * clamped + gutter * (clamped - 1).clamp(0, columns);
}

/// The percentage width of a [span]-column cell.
double columnWidthPercent({required int span, required int columns}) {
  if (columns <= 0) {
    return 0;
  }
  return (span.clamp(0, columns) / columns) * 100;
}
