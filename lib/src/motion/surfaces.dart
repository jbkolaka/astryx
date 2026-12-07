// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import 'tokens.dart';

/// The standard Astryx motion surfaces.
///
/// Astryx describes motion by intent rather than by raw curve: a disclosure
/// expands, a contextual surface fades and scales, an expanded surface grows
/// from its trigger. Components can ask for the surface they are animating and
/// resolve the duration/curve from the active theme.
enum AstryxMotionSurface {
  /// Expanding and collapsing content.
  disclosure,

  /// Menus, popovers and tooltips.
  contextual,

  /// A surface growing into another surface.
  expand,

  /// A surface invoked from a trigger.
  invoke,

  /// A simple fade.
  fade;

  /// The surface duration for [motion].
  Duration duration(AstryxMotion motion) => switch (this) {
    AstryxMotionSurface.disclosure => motion.medium,
    AstryxMotionSurface.contextual => motion.fast,
    AstryxMotionSurface.expand => motion.medium,
    AstryxMotionSurface.invoke => motion.medium,
    AstryxMotionSurface.fade => motion.fast,
  };

  /// The surface curve for [motion].
  Curve curve(AstryxMotion motion) => switch (this) {
    AstryxMotionSurface.disclosure => motion.curve,
    AstryxMotionSurface.contextual => motion.curve,
    AstryxMotionSurface.expand => motion.curve,
    AstryxMotionSurface.invoke => motion.curve,
    AstryxMotionSurface.fade => Curves.easeOut,
  };
}

/// Resolution helper for the active [AstryxMotion].
extension AstryxMotionSurfaceResolution on AstryxMotion {
  /// The duration for [surface].
  Duration durationForSurface(AstryxMotionSurface surface) =>
      surface.duration(this);

  /// The curve for [surface].
  Curve curveForSurface(AstryxMotionSurface surface) => surface.curve(this);
}
