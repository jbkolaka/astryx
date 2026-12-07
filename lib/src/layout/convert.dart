// Copyright (c) Meta Platforms, Inc. and affiliates.

/// CSS-to-Flutter unit conversion.
library;

/// The root font size Astryx uses for `rem` values in its web themes.
const double baseFontSize = 16;

/// Converts a `rem` value to logical pixels.
double rem(num value) => value * baseFontSize;

/// Converts a CSS pixel value to a Flutter logical pixel.
double px(num value) => value.toDouble();

/// Converts a percentage of [total] to logical pixels.
double percent(num value, double total) => total * value / 100;
