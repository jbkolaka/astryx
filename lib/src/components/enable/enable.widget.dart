// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import 'enable.extension.dart';

/// Enables or disables a group of Astryx widgets.
///
/// Mirrors Carbon's `CEnable`. Components read [AEnable.of] (or the
/// [AEnableContextExtension] getter) and combine it with their own `isDisabled`
/// prop.
class AEnable extends StatelessWidget {
  /// Creates an enable scope.
  const AEnable({
    super.key,
    this.value = true,
    this.inheritFromParent = true,
    required this.child,
  });

  /// Whether widgets below this scope are enabled.
  final bool value;

  /// Whether the scope starts from its parent's value.
  final bool inheritFromParent;

  /// The subtree.
  final Widget child;

  /// The nearest enabled value, or `null` when there is no scope.
  static bool? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_InheritedAEnable>()?.value;

  bool _resolve(BuildContext context) {
    if (!inheritFromParent) {
      return value;
    }
    return context.astryxEnabled ? value : false;
  }

  @override
  Widget build(BuildContext context) {
    return _InheritedAEnable(value: _resolve(context), child: child);
  }
}

class _InheritedAEnable extends InheritedWidget {
  const _InheritedAEnable({required this.value, required super.child});

  final bool value;

  @override
  bool updateShouldNotify(_InheritedAEnable oldWidget) =>
      value != oldWidget.value;
}
