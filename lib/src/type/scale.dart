// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The named steps of an Astryx modular type ladder.
///
/// Themes derive the actual pixel sizes from `base` and `ratio`; this enum
/// gives component APIs a stable name for each rung.
enum AstryxTypeToken {
  xs,
  sm,
  md,
  lg,
  xl,
  xl2,
  xl3,
  xl4,
  xl5;

  /// The CSS token name, e.g. `2xl`.
  String get cssName => switch (this) {
    AstryxTypeToken.xs => 'xs',
    AstryxTypeToken.sm => 'sm',
    AstryxTypeToken.md => 'md',
    AstryxTypeToken.lg => 'lg',
    AstryxTypeToken.xl => 'xl',
    AstryxTypeToken.xl2 => '2xl',
    AstryxTypeToken.xl3 => '3xl',
    AstryxTypeToken.xl4 => '4xl',
    AstryxTypeToken.xl5 => '5xl',
  };
}

/// The default modular type defaults used when a theme omits its own block.
const double defaultTypeBase = 14;
const double defaultTypeRatio = 1.2;
