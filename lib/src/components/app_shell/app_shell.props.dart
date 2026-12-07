// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a AppShell.
enum AAppShellVariant { neutral, info, success, warning, error }

/// Props for [AAppShell].
class AAppShellProps {
  /// Creates appshell props.
  const AAppShellProps({
    this.label,
    this.description,
    this.variant = AAppShellVariant.neutral,
  });

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final AAppShellVariant variant;
}
