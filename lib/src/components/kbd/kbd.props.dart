// Copyright (c) Meta Platforms, Inc. and affiliates.

/// Props for [AKbd].
class AKbdProps {
  /// Creates keyboard-shortcut props.
  const AKbdProps({required this.keys, this.separator = '+', this.size = 12});

  /// The keys in the shortcut, e.g. `['⌘', 'K']`.
  final List<String> keys;

  /// The separator between keys.
  final String separator;

  /// The font size of each key cap.
  final double size;
}
