// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import 'enable.widget.dart';

/// Reads the nearest [AEnable] value.
extension AEnableContextExtension on BuildContext {
  /// Whether Astryx widgets below this context are enabled.
  bool get astryxEnabled => AEnable.of(this) ?? true;
}
