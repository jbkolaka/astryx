// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// Astryx responsive breakpoints, matching the web theme's layout ranges.
enum AstryxBreakpoint {
  sm(0),
  md(640),
  lg(1024),
  xl(1280),
  max(1600);

  const AstryxBreakpoint(this.minWidth);

  /// The minimum viewport width in logical pixels.
  final double minWidth;

  /// The breakpoint that applies at [width].
  static AstryxBreakpoint of(double width) {
    var result = AstryxBreakpoint.sm;
    for (final breakpoint in AstryxBreakpoint.values) {
      if (width >= breakpoint.minWidth) {
        result = breakpoint;
      }
    }
    return result;
  }

  /// Whether [width] is at least this breakpoint's minimum.
  bool matches(double width) => width >= minWidth;
}

/// Convenience helpers for the current [MediaQuery].
extension AstryxBreakpointContext on BuildContext {
  /// The current viewport width.
  double get astryxWidth => MediaQuery.sizeOf(this).width;

  /// The active Astryx breakpoint.
  AstryxBreakpoint get astryxBreakpoint => AstryxBreakpoint.of(astryxWidth);

  /// Whether the viewport is at least [breakpoint] wide.
  bool astryxAtLeast(AstryxBreakpoint breakpoint) =>
      breakpoint.matches(astryxWidth);
}
