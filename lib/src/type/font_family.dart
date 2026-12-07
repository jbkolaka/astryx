// Copyright (c) Meta Platforms, Inc. and affiliates.

/// Astryx font-family tokens.
///
/// Themes carry their own families in [AstryxTypography], but component code
/// and the Material bridge sometimes need a family by role. Keep the default
/// fallback lists next to the role names so both agree.
library;

/// The default Astryx sans/body family.
const String body = 'Outfit';

/// The default Astryx display/heading family.
const String heading = 'Fraunces';

/// The default Astryx code family.
const String code = 'JetBrains Mono';

/// A serif family used by the Chocolate theme.
const String serif = 'Fraunces';

/// A monospace stack used when no theme family is available.
const String monoFallback = 'monospace';

/// CSS-style fallback lists keyed by role.
const Map<String, String> fontFamilies = <String, String>{
  'body': body,
  'heading': heading,
  'code': code,
  'serif': serif,
};

/// Parses a CSS `font-family` list into Flutter fallback families.
List<String> parseFontList(String css) {
  return css
      .split(',')
      .map((family) => family.trim().replaceAll(RegExp(r'''^["']|["']$'''), ''))
      .where((family) => family.isNotEmpty)
      .toList(growable: false);
}

/// Resolves a font family by role, falling back to [body].
String fontFamily(String role) => fontFamilies[role] ?? body;
