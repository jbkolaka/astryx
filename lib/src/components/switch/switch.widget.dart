import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';
import '../internal/primitives.dart';

import 'switch.styles.dart';

export 'switch.props.dart';

/// Astryx switch.
///
/// A themed boolean control. The `on` state is the Astryx accent wash; the thumb
/// rides the track with the theme's motion duration when flipped.
class ASwitch extends StatefulWidget {
  /// Creates a switch.
  const ASwitch({
    super.key,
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

  @override
  State<ASwitch> createState() => _ASwitchState();
}

class _ASwitchState extends State<ASwitch> {
  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final enabled = widget.enabled && widget.onChanged != null;

    return AInteractive(
      enabled: enabled,
      onPressed: () => widget.onChanged?.call(!widget.value),
      builder: (context, state, hovered, focused) {
        final colors = aSwitchColors(theme, state);
        return Container(
          width: 40,
          height: 22,
          decoration: BoxDecoration(
            color: colors.track,
            borderRadius: theme.radius.fullRadius,
            border: Border.all(color: colors.border, width: 1),
          ),
          child: AnimatedAlign(
            duration: theme.motion.fast,
            curve: theme.motion.curve,
            alignment: widget.value
                ? Alignment.centerRight
                : Alignment.centerLeft,
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: colors.thumb,
                shape: BoxShape.circle,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Color(0xFF000000).withValues(alpha: 0.18),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
