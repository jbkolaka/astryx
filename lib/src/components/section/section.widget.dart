// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';
import '../heading/index.dart';
import '../text/index.dart';

import 'section.props.dart';
import 'section.styles.dart';

export 'section.props.dart';

/// Astryx section.
///
/// A titled surface that groups related content, mirroring the web `Section`
/// component.
class ASection extends StatelessWidget {
  /// Creates a section.
  const ASection({
    super.key,
    this.title,
    this.description,
    this.trailing,
    this.child,
    this.variant = ASectionVariant.section,
    this.padding = const EdgeInsets.all(16),
  });

  /// An optional section heading.
  final String? title;

  /// Optional supporting copy.
  final String? description;

  /// Optional trailing content beside the heading.
  final Widget? trailing;

  /// The section content.
  final Widget? child;

  /// The visual variant.
  final ASectionVariant variant;

  /// The inner padding.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final theme = AstryxTheme.of(context);
    final hasHeader = title != null || description != null || trailing != null;

    final List<Widget> content = <Widget>[];

    if (hasHeader) {
      final List<Widget> headingChildren = <Widget>[];

      final Widget? heading = title == null ? null : AHeading(title!, level: 4);
      final Widget? descriptionText = description == null
          ? null
          : AText(
              description!,
              color: ATextColor.secondary,
              size: ATextSize.sm,
            );

      if (heading != null) {
        headingChildren.add(heading);
      }
      if (descriptionText != null) {
        headingChildren.add(SizedBox(height: theme.spacing.s1));
        headingChildren.add(descriptionText);
      }

      final List<Widget> rowChildren = <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: headingChildren,
          ),
        ),
      ];
      if (trailing != null) {
        rowChildren.add(trailing!);
      }

      content.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: rowChildren,
        ),
      );
    }

    if (child != null) {
      if (hasHeader) {
        content.add(SizedBox(height: theme.spacing.s4));
      }
      content.add(child!);
    }

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: aSectionBackground(theme, variant),
        borderRadius: theme.radius.containerRadius,
        border: variant == ASectionVariant.transparent
            ? null
            : Border.all(color: aSectionBorder(theme, variant)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: content,
      ),
    );
  }
}
