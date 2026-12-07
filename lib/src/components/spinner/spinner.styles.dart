// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'spinner.props.dart';

/// Resolves the spinner color.
Color aSpinnerColor(AstryxThemeData theme, ASpinnerShade shade) =>
    switch (shade) {
      ASpinnerShade.accent => theme.palette.accent,
      ASpinnerShade.neutral => theme.palette.textSecondary,
      ASpinnerShade.inherit => theme.palette.textPrimary,
    };
