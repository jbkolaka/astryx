// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// Resolves the key-cap decoration.
BoxDecoration aKbdDecoration(Color background, Color border, double radius) =>
    BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: border),
    );
