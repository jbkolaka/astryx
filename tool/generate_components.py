#!/usr/bin/env python3
"""Generates token-styled Astryx Flutter component scaffolds.

Mirrors the Carbon Flutter port's per-component module layout
(`<component>/<component>.{props,styles,widget}.dart` + `index.dart`) for every
Astyx top-level component that does not have a hand-written implementation yet.

Usage:
    python3 tool/generate_components.py
"""

from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent

# (directory, class name, display name, has_description)
COMPONENTS = [
    # Feedback and status
    ("alert", "Alert", "Alert", True),
    ("alert_dialog", "AlertDialog", "AlertDialog", True),
    ("banner", "Banner", "Banner", True),
    ("empty_state", "EmptyState", "EmptyState", True),
    ("info_tip", "InfoTip", "InfoTip", True),
    ("progress_bar", "ProgressBar", "ProgressBar", False),
    ("status_dot", "StatusDot", "StatusDot", False),
    ("skeleton", "Skeleton", "Skeleton", False),
    # Typography and content display
    ("blockquote", "Blockquote", "Blockquote", False),
    ("code_block", "CodeBlock", "CodeBlock", True),
    ("timestamp", "Timestamp", "Timestamp", False),
    ("timer", "Timer", "Timer", False),
    ("token", "Token", "Token", False),
    # Forms and inputs
    ("checkbox_input", "CheckboxInput", "CheckboxInput", False),
    ("checkbox_list", "CheckboxList", "CheckboxList", True),
    ("collapsible", "Collapsible", "Collapsible", True),
    ("copy", "Copy", "Copy", False),
    ("copy_button", "CopyButton", "CopyButton", False),
    ("date_input", "DateInput", "DateInput", False),
    ("date_range_input", "DateRangeInput", "DateRangeInput", False),
    ("date_time_input", "DateTimeInput", "DateTimeInput", False),
    ("file_input", "FileInput", "FileInput", False),
    ("field", "Field", "Field", True),
    ("form_layout", "FormLayout", "FormLayout", False),
    ("hover_card", "HoverCard", "HoverCard", True),
    ("input_group", "InputGroup", "InputGroup", False),
    ("list", "List", "List", False),
    ("markdown", "Markdown", "Markdown", True),
    ("multi_selector", "MultiSelector", "MultiSelector", False),
    ("nav_icon", "NavIcon", "NavIcon", False),
    ("nav_menu", "NavMenu", "NavMenu", True),
    ("number_input", "NumberInput", "NumberInput", False),
    ("power_search", "PowerSearch", "PowerSearch", True),
    ("radio_list", "RadioList", "RadioList", True),
    ("selectable_card", "SelectableCard", "SelectableCard", False),
    ("selectable_card_group", "SelectableCardGroup", "SelectableCardGroup", False),
    ("selector", "Selector", "Selector", False),
    ("slider", "Slider", "Slider", False),
    ("stack", "Stack", "Stack", False),
    ("switch", "Switch", "Switch", False),
    ("tab_list", "TabList", "TabList", True),
    ("textarea", "TextArea", "TextArea", False),
    ("text_input", "TextInput", "TextInput", False),
    ("time_input", "TimeInput", "TimeInput", False),
    ("toggle_button", "ToggleButton", "ToggleButton", False),
    ("tokenizer", "Tokenizer", "Tokenizer", True),
    ("toolbar", "Toolbar", "Toolbar", False),
    ("transfer_list", "TransferList", "TransferList", True),
    ("visually_hidden", "VisuallyHidden", "VisuallyHidden", False),
    # Overlays and navigation primitives
    ("bottom_sheet", "BottomSheet", "BottomSheet", True),
    ("context_menu", "ContextMenu", "ContextMenu", True),
    ("dialog", "Dialog", "Dialog", True),
    ("drawer", "Drawer", "Drawer", True),
    ("dropdown_menu", "DropdownMenu", "DropdownMenu", True),
    ("lightbox", "Lightbox", "Lightbox", False),
    ("more_menu", "MoreMenu", "MoreMenu", True),
    ("overlay", "Overlay", "Overlay", False),
    ("popover", "Popover", "Popover", True),
    ("toast", "Toast", "Toast", True),
    ("coachmark", "Coachmark", "Coachmark", True),
    ("command_palette", "CommandPalette", "CommandPalette", True),

    # Media, navigation and content composites that round out the core surface.
    ("app_shell", "AppShell", "AppShell", True),
    ("aspect_ratio", "AspectRatio", "AspectRatio", False),
    ("avatar", "Avatar", "Avatar", False),
    ("avatar_group", "AvatarGroup", "AvatarGroup", False),
    ("calendar", "Calendar", "Calendar", False),
    ("carousel", "Carousel", "Carousel", False),
    ("center", "Center", "Center", False),
    ("chat", "Chat", "Chat", True),
    ("citation", "Citation", "Citation", False),
    ("comment_pin", "CommentPin", "CommentPin", False),
    ("complex_selector", "ComplexSelector", "ComplexSelector", False),
    ("field_status", "FieldStatus", "FieldStatus", True),
    ("indicator", "Indicator", "Indicator", False),
    ("overflow_list", "OverflowList", "OverflowList", True),
    ("outline", "Outline", "Outline", False),
    ("scrollable_area", "ScrollableArea", "ScrollableArea", False),
    ("stepper", "Stepper", "Stepper", False),
    ("swipe", "Swipe", "Swipe", False),
    ("table", "Table", "Table", True),
    ("thumbnail", "Thumbnail", "Thumbnail", False),
    ("typeahead", "Typeahead", "Typeahead", True),
    ("tree_list", "TreeList", "TreeList", True),
]


def pascal(name: str) -> str:
    return "".join(part.capitalize() for part in name.split("_"))


def lower(name: str) -> str:
    return "".join(part.lower() for part in name.split("_"))


def emit_component(directory: str, class_name: str, display: str, has_description: bool) -> None:
    props = f"""// Copyright (c) Meta Platforms, Inc. and affiliates.

/// The visual style of a {display}.
enum A{class_name}Variant {{
  neutral,
  info,
  success,
  warning,
  error,
}}

/// Props for [A{class_name}].
class A{class_name}Props {{
  /// Creates {lower(directory)} props.
  const A{class_name}Props({{
    this.label,
    this.description,
    this.variant = A{class_name}Variant.neutral,
  }});

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final A{class_name}Variant variant;
}}
"""

    styles = f"""// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme_data.dart';

import '{directory}.props.dart';

/// The resolved colors of a {display}.
@immutable
class A{class_name}Colors {{
  /// Creates a color set.
  const A{class_name}Colors({{
    required this.background,
    required this.foreground,
    required this.border,
  }});

  /// The fill.
  final Color background;

  /// The content color.
  final Color foreground;

  /// The border color.
  final Color border;
}}

/// Resolves the {lower(directory)} colors for [variant].
A{class_name}Colors a{class_name}Colors(AstryxThemeData theme, A{class_name}Variant variant) {{
  final palette = theme.palette;
  return switch (variant) {{
    A{class_name}Variant.neutral => A{class_name}Colors(
      background: palette.backgroundMuted,
      foreground: palette.textSecondary,
      border: palette.border,
    ),
    A{class_name}Variant.info => A{class_name}Colors(
      background: palette.infoMuted,
      foreground: palette.onInfoMuted,
      border: palette.info,
    ),
    A{class_name}Variant.success => A{class_name}Colors(
      background: palette.successMuted,
      foreground: palette.onSuccessMuted,
      border: palette.success,
    ),
    A{class_name}Variant.warning => A{class_name}Colors(
      background: palette.warningMuted,
      foreground: palette.onWarningMuted,
      border: palette.warning,
    ),
    A{class_name}Variant.error => A{class_name}Colors(
      background: palette.errorMuted,
      foreground: palette.onErrorMuted,
      border: palette.error,
    ),
  }};
}}
"""

    widget = f"""// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../themes/astryx_theme.dart';

import '{directory}.props.dart';
import '{directory}.styles.dart';

export '{directory}.props.dart';

/// Astryx {lower(directory)}.
class A{class_name} extends StatelessWidget {{
  /// Creates a {lower(directory)}.
  const A{class_name}({{
    super.key,
    this.label,
    this.description,
    this.variant = A{class_name}Variant.neutral,
  }});

  /// The label.
  final String? label;

  /// The optional supporting copy.
  final String? description;

  /// The visual variant.
  final A{class_name}Variant variant;

  @override
  Widget build(BuildContext context) {{
    final theme = AstryxTheme.of(context);
    final colors = a{class_name}Colors(theme, variant);

    final List<Widget> children = <Widget>[];
    if (label != null) {{
      children.add(
        Text(
          label!,
          style: theme.typography.labelSmall.copyWith(
            color: colors.foreground,
            height: 1.3,
          ),
        ),
      );
    }}
    if (description != null) {{
      children.add(
        Text(
          description!,
          style: theme.typography.caption.copyWith(
            color: colors.foreground,
            height: 1.3,
          ),
        ),
      );
    }}

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: theme.radius.fullRadius,
        border: Border.all(color: colors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }}
}}
"""

    index = f"""export '{directory}.props.dart';
export '{directory}.styles.dart';
export '{directory}.widget.dart';
"""

    directory_path = REPO_ROOT / "lib" / "src" / "components" / directory
    directory_path.mkdir(parents=True, exist_ok=True)
    (directory_path / f"{directory}.props.dart").write_text(props)
    (directory_path / f"{directory}.styles.dart").write_text(styles)
    (directory_path / f"{directory}.widget.dart").write_text(widget)
    (directory_path / "index.dart").write_text(index)


def main() -> None:
    for directory, class_name, display, has_description in COMPONENTS:
        emit_component(directory, class_name, display, has_description)


if __name__ == "__main__":
    main()
