// Copyright (c) Meta Platforms, Inc. and affiliates.

/// Astryx grid configuration.
library;

/// A responsive column configuration.
class GridBreakpoint {
  /// Creates a grid breakpoint.
  const GridBreakpoint({
    required this.columns,
    required this.margin,
    required this.width,
  });

  /// The number of columns at this breakpoint.
  final int columns;

  /// The outer page margin in logical pixels.
  final double margin;

  /// The minimum viewport width.
  final double width;
}

/// Astryx's responsive grid configuration.
abstract final class AstryxGridConfig {
  /// The CSS class prefix used by the web implementation.
  static const String prefix = 'astryx';

  /// The default number of columns.
  static const int columns = 12;

  /// The default gutter.
  static const double gutter = 24;

  /// A condensed gutter.
  static const double gutterCondensed = 8;

  /// Breakpoint configuration.
  static const Map<String, GridBreakpoint> breakpoints =
      <String, GridBreakpoint>{
        'sm': GridBreakpoint(columns: 4, margin: 16, width: 0),
        'md': GridBreakpoint(columns: 8, margin: 24, width: 640),
        'lg': GridBreakpoint(columns: 12, margin: 32, width: 1024),
        'xl': GridBreakpoint(columns: 12, margin: 48, width: 1280),
        'max': GridBreakpoint(columns: 12, margin: 64, width: 1600),
      };
}
