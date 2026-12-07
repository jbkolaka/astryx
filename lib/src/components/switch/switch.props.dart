import 'package:flutter/widgets.dart';

/// Props for [ASwitch].
class ASwitchProps {
  /// Creates switch props.
  const ASwitchProps({
    this.value = false,
    this.onChanged,
    this.label,
    this.enabled = true,
  });

  /// The current on/off value.
  final bool value;

  /// Called with the next value when the switch is activated.
  final ValueChanged<bool>? onChanged;

  /// The optional help label.
  final String? label;

  /// Whether the switch can be toggled.
  final bool enabled;
}
