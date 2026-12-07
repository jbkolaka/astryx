// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a CommandPalette.
enum ACommandPaletteVariant { neutral, info, success, warning, error }

/// Props for [ACommandPalette].
class ACommandPaletteProps {
  /// Creates commandpalette props.
  const ACommandPaletteProps({
    this.label,
    this.description,
    this.variant = ACommandPaletteVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final ACommandPaletteVariant variant;
}
