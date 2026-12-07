// Copyright (c) Meta Platforms, Inc. and affiliates.

library;

/// Regular control height.
const double sizeSm = 32;

/// Medium control height.
const double sizeMd = 40;

/// Large control height.
const double sizeLg = 48;

/// Extra-large hit target.
const double sizeXl = 56;

/// Icon sizes.
const double iconSizeSm = 16;
const double iconSizeMd = 20;
const double iconSizeLg = 24;

/// Named control sizes used by interactive components.
enum AstryxSize {
  sm(sizeSm),
  md(sizeMd),
  lg(sizeLg),
  xl(sizeXl);

  const AstryxSize(this.value);

  /// The height in logical pixels.
  final double value;

  /// Parses a web `size` prop (`sm`, `md`, `lg`).
  static AstryxSize fromName(String? name) => switch (name) {
    'sm' || 'small' => AstryxSize.sm,
    'lg' || 'large' => AstryxSize.lg,
    'xl' => AstryxSize.xl,
    _ => AstryxSize.md,
  };
}

/// Common control heights in logical pixels.
const Map<AstryxSize, double> sizes = <AstryxSize, double>{
  AstryxSize.sm: sizeSm,
  AstryxSize.md: sizeMd,
  AstryxSize.lg: sizeLg,
  AstryxSize.xl: sizeXl,
};

/// Container widths from the Astryx layout scale.
const double containerSm = 320;
const double containerMd = 640;
const double containerLg = 1024;
