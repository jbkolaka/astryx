// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'astryx_theme_data.dart';

/// Provides an [AstryxThemeData] to the widget tree.
///
/// This is the Astryx equivalent of Carbon's `CarbonTheme` inherited widget. It
/// sits alongside the Material [Theme] rather than replacing it, so widgets can
/// resolve semantic Astryx tokens with [AstryxTheme.of] and still use ordinary
/// Material widgets.
///
/// ```dart
/// AstryxTheme(
///   data: AstryxThemes.neutral,
///   child: MaterialApp(home: MyPage()),
/// )
/// ```
class AstryxTheme extends InheritedWidget {
  /// Creates a theme provider.
  const AstryxTheme({super.key, required this.data, required super.child});

  /// The theme exposed to descendants.
  final AstryxThemeData data;

  /// The nearest theme data.
  ///
  /// Throws a [FlutterError] when there is no [AstryxTheme] ancestor.
  static AstryxThemeData of(BuildContext context) {
    final theme = maybeOf(context);
    if (theme == null) {
      throw FlutterError.fromParts(<DiagnosticsNode>[
        ErrorSummary('No AstryxTheme found in the widget tree.'),
        ErrorDescription(
          'AstryxTheme.of() was called with a context that does not contain an '
          'AstryxTheme ancestor.',
        ),
        ErrorHint(
          'Wrap the app (or the relevant subtree) in an AstryxTheme. '
          'AnimatedAstryxTheme also works and cross-fades between themes.',
        ),
      ]);
    }
    return theme;
  }

  /// The nearest theme data, or `null` when there is no [AstryxTheme] ancestor.
  static AstryxThemeData? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AstryxTheme>()?.data;

  @override
  bool updateShouldNotify(AstryxTheme oldWidget) => data != oldWidget.data;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('name', data.name));
    properties.add(
      DiagnosticsProperty<Brightness>('brightness', data.brightness),
    );
  }
}

/// Cross-fades between [AstryxThemeData] values.
///
/// Mirrors Carbon's `AnimatedCarbonTheme`. The transition honours the platform's
/// reduce-motion setting: when [MediaQuery.disableAnimationsOf] is true the new
/// theme is applied immediately.
class AnimatedAstryxTheme extends StatelessWidget {
  /// Creates an animated theme provider.
  const AnimatedAstryxTheme({
    super.key,
    required this.data,
    required this.child,
    this.duration = const Duration(milliseconds: 300),
    this.curve,
  });

  /// The target theme.
  final AstryxThemeData data;

  /// The child subtree.
  final Widget child;

  /// The animation duration. Defaults to 300 ms.
  final Duration duration;

  /// The animation curve. Defaults to the theme's motion curve.
  final Curve? curve;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduceMotion) {
      return AstryxTheme(data: data, child: child);
    }

    return TweenAnimationBuilder<AstryxThemeData>(
      tween: _AstryxThemeDataTween(end: data),
      duration: duration,
      curve: curve ?? data.motion.curve,
      builder: (context, value, child) =>
          AstryxTheme(data: value, child: child!),
      child: child,
    );
  }
}

class _AstryxThemeDataTween extends Tween<AstryxThemeData> {
  _AstryxThemeDataTween({super.end});

  @override
  AstryxThemeData lerp(double t) => begin!.lerp(end, t);
}

/// Convenience access to the nearest [AstryxThemeData].
extension AstryxThemeContext on BuildContext {
  /// The nearest Astryx theme.
  AstryxThemeData get astryxTheme => AstryxTheme.of(this);

  /// The nearest semantic Astryx colors.
  AstryxPalette get astryxColors => astryxTheme.palette;
}
