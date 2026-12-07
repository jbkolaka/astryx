// Copyright (c) Meta Platforms, Inc. and affiliates.

/// Astryx grid breakpoints.
library;

import '../layout/breakpoint.dart';

/// Breakpoint names in ascending order.
const List<String> breakpointNames = <String>['sm', 'md', 'lg', 'xl', 'max'];

/// Resolves the grid breakpoint for [width].
AstryxBreakpoint gridBreakpointForWidth(double width) =>
    AstryxBreakpoint.of(width);

/// The infix used by responsive class-style helpers.
String breakpointInfix(String name) => '-$name';

/// The current breakpoint name for [width].
String breakpointNameForWidth(double width) =>
    gridBreakpointForWidth(width).name;
