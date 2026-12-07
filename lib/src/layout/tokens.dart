// Copyright (c) Meta Platforms, Inc. and affiliates.

/// Named Astryx layout tokens.
library;

export 'border_radius.dart';
export 'breakpoint.dart';
export 'spacing.dart';

/// The fractional Astryx spacing ladder, exposed as stable names.
const List<double> spacingScale = <double>[
  3,
  6,
  9,
  12,
  18,
  24,
  30,
  36,
  42,
  48,
  54,
  60,
];

/// The semantic corner roles, exposed as stable names.
const List<String> radiusTokens = <String>[
  'none',
  'inner',
  'element',
  'container',
  'page',
  'chat',
  'full',
];
