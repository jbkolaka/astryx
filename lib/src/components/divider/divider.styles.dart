// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import 'divider.props.dart';

/// Resolves the divider color.
Color aDividerColor(AstryxThemeData theme, ADividerVariant variant) =>
    variant == ADividerVariant.strong
    ? theme.palette.borderEmphasized
    : theme.palette.border;
