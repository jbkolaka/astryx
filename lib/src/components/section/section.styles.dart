// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'section.props.dart';

/// Resolves the section fill.
Color aSectionBackground(AstryxThemeData theme, ASectionVariant variant) =>
    switch (variant) {
      ASectionVariant.section => theme.palette.backgroundSurface,
      ASectionVariant.transparent => const Color(0x00000000),
      ASectionVariant.muted => theme.palette.backgroundMuted,
    };

/// Resolves the section border.
Color aSectionBorder(AstryxThemeData theme, ASectionVariant variant) =>
    variant == ASectionVariant.transparent
    ? const Color(0x00000000)
    : theme.palette.border;
