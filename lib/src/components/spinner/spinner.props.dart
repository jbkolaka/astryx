// Copyright (c) Meta Platforms, Inc. and affiliates.

/// Props for [ASpinner].
class ASpinnerProps {
  /// Creates spinner props.
  const ASpinnerProps({
    this.size = 16,
    this.shade = ASpinnerShade.accent,
    this.semanticLabel,
  });

  /// The diameter in logical pixels.
  final double size;

  /// The spinner color role.
  final ASpinnerShade shade;

  /// An accessibility label.
  final String? semanticLabel;
}

/// The color role of a spinner.
enum ASpinnerShade { accent, neutral, inherit }
