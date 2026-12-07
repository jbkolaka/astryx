// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

/// The corner-radius scale shared by every Astryx theme.
///
/// Astryx exposes semantic radius tokens (`--radius-*`) rather than a numeric
/// ladder, so component code asks for the role it needs — an element, a
/// container, a page — instead of a raw size. Values are logical pixels,
/// converted from the CSS `rem`/`px` declarations in `packages/themes`.
///
/// Mirrors Carbon's `layout/border_radius.dart`.
@immutable
class AstryxRadius {
  /// Creates a radius scale.
  const AstryxRadius({
    required this.none,
    required this.inner,
    required this.element,
    required this.container,
    required this.page,
    required this.chat,
    required this.full,
  });

  /// The default Astryx radius scale.
  static const AstryxRadius standard = AstryxRadius(
    none: 0,
    inner: 6,
    element: 8,
    container: 12,
    page: 24,
    chat: 28,
    full: 9999,
  );

  /// Square corners.
  final double none;

  /// Corners nested inside an element, such as avatars or inputs.
  final double inner;

  /// The radius of a control or small element.
  final double element;

  /// The radius of a container such as a card or panel.
  final double container;

  /// The radius of a page-level surface.
  final double page;

  /// The radius used for chat bubbles.
  final double chat;

  /// Fully rounded corners.
  final double full;

  /// A [BorderRadius] with the [none] radius.
  BorderRadius get noneRadius => BorderRadius.circular(none);

  /// A [BorderRadius] with the [inner] radius.
  BorderRadius get innerRadius => BorderRadius.circular(inner);

  /// A [BorderRadius] with the [element] radius.
  BorderRadius get elementRadius => BorderRadius.circular(element);

  /// A [BorderRadius] with the [container] radius.
  BorderRadius get containerRadius => BorderRadius.circular(container);

  /// A [BorderRadius] with the [page] radius.
  BorderRadius get pageRadius => BorderRadius.circular(page);

  /// A [BorderRadius] with the [chat] radius.
  BorderRadius get chatRadius => BorderRadius.circular(chat);

  /// A [BorderRadius] with the [full] radius.
  BorderRadius get fullRadius => BorderRadius.circular(full);

  /// Returns a copy with the given values replaced.
  AstryxRadius copyWith({
    double? none,
    double? inner,
    double? element,
    double? container,
    double? page,
    double? chat,
    double? full,
  }) {
    return AstryxRadius(
      none: none ?? this.none,
      inner: inner ?? this.inner,
      element: element ?? this.element,
      container: container ?? this.container,
      page: page ?? this.page,
      chat: chat ?? this.chat,
      full: full ?? this.full,
    );
  }

  /// Linearly interpolates between two radius scales.
  static AstryxRadius lerp(AstryxRadius a, AstryxRadius b, double t) {
    double l(double x, double y) => x + (y - x) * t;
    return AstryxRadius(
      none: l(a.none, b.none),
      inner: l(a.inner, b.inner),
      element: l(a.element, b.element),
      container: l(a.container, b.container),
      page: l(a.page, b.page),
      chat: l(a.chat, b.chat),
      full: l(a.full, b.full),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AstryxRadius &&
      other.none == none &&
      other.inner == inner &&
      other.element == element &&
      other.container == container &&
      other.page == page &&
      other.chat == chat &&
      other.full == full;

  @override
  int get hashCode =>
      Object.hash(none, inner, element, container, page, chat, full);
}
