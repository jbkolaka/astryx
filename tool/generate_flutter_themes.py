import json, re, pathlib

ROOT = pathlib.Path(__file__).resolve().parents[1]
DATA = json.load(open(ROOT / 'tool/theme-tokens.json'))

THEMES = ['butter','chocolate','gothic','matcha','neutral','stone','y2k']
THEME_CLASS = {
    'butter':'ButterTheme','chocolate':'ChocolateTheme','gothic':'GothicTheme',
    'matcha':'MatchaTheme','neutral':'NeutralTheme','stone':'StoneTheme','y2k':'Y2kTheme',
}

# union of color tokens
union = set()
for t in DATA.values():
    union.update(k for k in t['tokens'] if k.startswith('--color-'))
TOKENS = sorted(union)

def camel(token: str) -> str:
    return re.sub(r'-([a-z0-9])', lambda m: m.group(1).upper(), token)

def parse_color(value: str) -> int:
    """Return ARGB int from a CSS color literal."""
    v = value.strip()
    if v.lower() == 'transparent': return 0x00000000
    if v.lower() == 'black': return 0xFF000000
    if v.lower() == 'white': return 0xFFFFFFFF
    if not v.startswith('#'):
        raise ValueError(f'unsupported color {value!r}')
    h = v[1:]
    if len(h) == 3 or len(h) == 4:
        h = ''.join(c*2 for c in h)
    if len(h) == 6:
        h += 'FF'
    if len(h) != 8:
        raise ValueError(f'unsupported color {value!r}')
    r, g, b, a = (int(h[i:i+2], 16) for i in (0, 2, 4, 6))
    return (a << 24) | (r << 16) | (g << 8) | b

def dart_color(argb: int) -> str:
    return f'Color(0x{argb:08X})'

def resolve_refs(tokens, mode_index):
    """Resolve var(--color-*) references for a single theme/mode."""
    cache = {}
    def resolve(key, stack=()):
        if key in cache:
            return cache[key]
        if key in stack:
            raise ValueError(f'cycle resolving {key}')
        raw = tokens[key][mode_index]
        m = re.fullmatch(r'var\((--color-[a-z0-9-]+)\)', raw.strip())
        if m:
            value = resolve(m.group(1), stack + (key,))
        else:
            value = raw
        cache[key] = value
        return value
    return {k: resolve(k) for k in tokens}

def theme_palette(theme, mode_index):
    tokens = DATA[theme]['tokens']
    # fill missing color tokens with sensible fallbacks
    filled = dict(tokens)
    for key in TOKENS:
        if key not in filled:
            fallback = {
                '--color-background-error-inverted': '--color-error',
                '--color-background-inverted': '--color-accent',
                '--color-on-info': '--color-on-dark',
            }.get(key)
            if not fallback or fallback not in filled:
                raise ValueError(f'{theme} missing {key} and no fallback')
            # copy the raw fallback value for this mode (may itself be a pair)
            src = filled[fallback]
            filled[key] = [src[0], src[1]]
    resolved = resolve_refs(filled, mode_index)
    lines = []
    for key in TOKENS:
        name = camel(key.removeprefix('--color-'))
        lines.append(f'      AstryxColorToken.{name}: {dart_color(parse_color(resolved[key]))},')
    return '\n'.join(lines)

def typography(theme):
    ty = DATA[theme]['typography']
    scale = ty['scale']
    body = ty['body']; heading = ty['heading']; code = ty['code']
    weights = heading.get('weights', {})
    weight_items = ', '.join(f'{k}: FontWeight.{v}' for k, v in weights.items())
    return f'''    typography: AstryxTypography(
      scale: AstryxTypeScale(base: {scale['base']}, ratio: {scale['ratio']}),
      bodyFamily: {body["family"]!r},
      bodyFallbacks: {body["fallbacks"]!r},
      headingFamily: {heading["family"]!r},
      headingFallbacks: {heading["fallbacks"]!r},
      headingWeights: <int, FontWeight>{{{weight_items}}},
      codeFamily: {code["family"]!r},
      codeFallbacks: {code["fallbacks"]!r},
    ),'''

def motion(theme):
    m = DATA[theme]['motion']
    nums = {k: float(v) for k, v in re.findall(r'(fast|medium|slow|ratio):\s*([0-9.]+)', m)}
    for k in ('fast', 'medium', 'slow'):
        nums[k] = int(nums[k])
    return f'''    motion: AstryxMotion(
      fast: Duration(milliseconds: {nums['fast']}),
      medium: Duration(milliseconds: {nums['medium']}),
      slow: Duration(milliseconds: {nums['slow']}),
      ratio: {nums['ratio']},
    ),'''

def radius(theme):
    tokens = DATA[theme]['tokens']
    defaults = {'--radius-none': 0.0, '--radius-full': 9999.0}
    keys = [('none','--radius-none'),('inner','--radius-inner'),('element','--radius-element'),
            ('container','--radius-container'),('page','--radius-page'),('chat','--radius-chat'),
            ('full','--radius-full')]
    vals = {}
    for name, key in keys:
        if key in tokens:
            vals[name] = to_px(tokens[key][0])
        else:
            vals[name] = defaults[key]
    return ('    radius: AstryxRadius(\n' +
            ''.join(f'      {k}: {fmt(v)},\n' for k, v in vals.items()) +
            '    ),')

def to_px(value):
    value = value.strip()
    if value.endswith('rem'):
        return float(value[:-3]) * 16.0
    if value.endswith('px'):
        return float(value[:-2])
    return float(value)

def fmt(v):
    return str(int(v)) if float(v).is_integer() else str(v)

def split_shadows(css):
    return [part.strip() for part in css.split(',') if part.strip()]

def box_shadow_literal(part):
    tokens = part.split()
    inset = False
    if tokens and tokens[0] == 'inset':
        inset = True
        tokens = tokens[1:]
    color = tokens[-1]
    lengths = tokens[:-1]
    x = to_px(lengths[0])
    y = to_px(lengths[1])
    blur = to_px(lengths[2]) if len(lengths) > 2 else 0.0
    spread = to_px(lengths[3]) if len(lengths) > 3 else 0.0
    argb = parse_color(color)
    inset_arg = ', inset: true' if inset else ''
    return (f'AstryxShadow(color: {dart_color(argb)}, offset: Offset({fmt(x)}, {fmt(y)}), '
            f'blurRadius: {fmt(blur)}, spreadRadius: {fmt(spread)}{inset_arg})')

NEUTRAL_SHADOWS = {
    'light': {
        'low': [(0,2,4,0,0x0D000000,False),(0,4,8,0,0x1A000000,False),(0,0,0,1,0x00000000,True)],
        'med': [(0,2,4,0,0x0D000000,False),(0,4,12,0,0x1A000000,False),(0,0,0,1,0x00000000,True)],
        'high': [(0,4,6,0,0x1A000000,False),(0,12,24,0,0x26000000,False),(0,0,0,1,0x00000000,True)],
    },
    'dark': {
        'low': [(0,2,4,0,0x40000000,False),(0,4,8,0,0x66000000,False),(0,0,0,1,0x14FFFFFF,True)],
        'med': [(0,2,4,0,0x59000000,False),(0,4,12,0,0x80000000,False),(0,0,0,1,0x1FFFFFFF,True)],
        'high': [(0,4,6,0,0x80000000,False),(0,12,24,0,0xB3000000,False),(0,0,0,1,0x26FFFFFF,True)],
    },
}

SHADOW_FIELDS = [('low','--shadow-low'),('medium','--shadow-med'),('high','--shadow-high'),
                 ('insetHover','--shadow-inset-hover'),('insetSelected','--shadow-inset-selected'),
                 ('insetSuccess','--shadow-inset-success'),('insetWarning','--shadow-inset-warning'),
                 ('insetError','--shadow-inset-error')]

def shadows(theme, mode_name):
    tokens = DATA[theme]['tokens']
    mode_index = 0 if mode_name == 'light' else 1
    lines = ['    shadows: AstryxShadows(']
    for field, key in SHADOW_FIELDS:
        raw = tokens[key][mode_index]
        if theme == 'neutral' and field in ('low', 'medium', 'high'):
            entries = NEUTRAL_SHADOWS[mode_name][field.replace('medium','med')]
            parts = [f'AstryxShadow(color: {dart_color(argb)}, offset: Offset({x}, {y}), blurRadius: {b}, '
                     f'spreadRadius: {s}{", inset: true" if inset else ""})'
                     for (x,y,b,s,argb,inset) in entries]
        else:
            parts = [box_shadow_literal(p) for p in split_shadows(raw)]
        lines.append(f'      {field}: <AstryxShadow>[')
        for p in parts:
            lines.append(f'        {p},')
        lines.append('      ],')
    lines.append('    ),')
    return '\n'.join(lines)

def spacing(theme):
    return '    spacing: AstryxSpacing(unit: 6),'

def theme_file(theme):
    cls = THEME_CLASS[theme]
    modes = DATA[theme]['modes']
    chunks = []
    chunks.append(f'''// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../motion/tokens.dart';
import '../../layout/border_radius.dart';
import '../../styles/shadows.dart';
import '../../layout/spacing.dart';
import '../../type/styles.dart';
import '../astryx_theme_data.dart';

/// The Astryx `{theme}` theme.
///
/// Generated from `packages/themes/{theme}/src/{theme}Theme.ts`. Each variant
/// is a complete, immutable token set; components should read tokens through
/// [AstryxThemeData] rather than hard-coding values.
abstract final class {cls} {{
  /// The theme's machine name.
  static const String name = '{theme}';
''')
    for mode in modes:
        brightness = 'Brightness.dark' if mode == 'dark' else 'Brightness.light'
        chunks.append(f'''
  /// The {mode} variant.
  static const AstryxThemeData {mode} = AstryxThemeData(
    name: name,
    brightness: {brightness},
    palette: AstryxPalette({{
{theme_palette(theme, 0 if mode == 'light' else 1)}
    }}),
{typography(theme)}
{motion(theme)}
{radius(theme)}
{shadows(theme, mode)}
{spacing(theme)}
  );
''')
    chunks.append('}\n')
    return ''.join(chunks)

# ---- generate theme files ----
for theme in THEMES:
    path = ROOT / f'lib/src/themes/{theme}/{theme}.dart'
    path.write_text(theme_file(theme))
    print('wrote', path)

# ---- generate astryx_theme_data.dart ----
enum_lines = []
getter_lines = []
for key in TOKENS:
    name = camel(key.removeprefix('--color-'))
    if name in {'colors', 'entries', 'resolve', 'copyWith', 'hashCode', 'runtimeType'}:
        raise ValueError(f'reserved palette name {name}')
    enum_lines.append(f"  {name}('{key.removeprefix('--color-')}'),")
    getter_lines.append(f'  Color get {name} => resolve(AstryxColorToken.{name});')

ENUM = '\n'.join(enum_lines)
GETTERS = '\n'.join(getter_lines)

template = r'''// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../styles/colors.dart';
import '../motion/tokens.dart';
import '../layout/border_radius.dart';
import '../styles/shadows.dart';
import '../layout/spacing.dart';
import '../type/styles.dart';

/// Every semantic color token an Astryx theme can define.
///
/// The names map 1:1 to the CSS custom properties in `packages/themes`, with
/// the `--color-` prefix removed and kebab-case converted to camelCase. Using an
/// enum keeps token lookup typed while avoiding a hundred-field value class per
/// theme.
enum AstryxColorToken {
__ENUM__;

  const AstryxColorToken(this.cssName);

  /// The token name as authored in the web theme, e.g. `background-body`.
  final String cssName;

  /// The full CSS custom property, e.g. `--color-background-body`.
  String get cssVariable => '--color-$cssName';
}

/// The resolved semantic colors for one Astryx theme variant.
///
/// A palette is a complete token set: every [AstryxColorToken] resolves to a
/// [Color]. Themes are generated in `lib/src/themes/<theme>/<theme>.dart`.
@immutable
class AstryxPalette {
  /// Creates a palette from a complete token map.
  const AstryxPalette(this._colors);

  final Map<AstryxColorToken, Color> _colors;

  /// All colors in this palette.
  Map<AstryxColorToken, Color> get colors => Map.unmodifiable(_colors);

  /// The token entries in this palette.
  Iterable<MapEntry<AstryxColorToken, Color>> get entries => _colors.entries;

  /// Resolves [token] to its color.
  ///
  /// Throws an [ArgumentError] when the palette does not define the token.
  Color resolve(AstryxColorToken token) {
    final color = _colors[token];
    if (color == null) {
      throw ArgumentError.value(
        token,
        'token',
        'AstryxPalette is missing a value for this token',
      );
    }
    return color;
  }

  /// Resolves [token], or returns `null` when it is not defined.
  Color? maybeResolve(AstryxColorToken token) => _colors[token];

  /// Resolves [token] to its color.
  Color operator [](AstryxColorToken token) => resolve(token);

  /// Returns a copy with [colors] merged over the current values.
  AstryxPalette copyWith({Map<AstryxColorToken, Color>? colors}) =>
      AstryxPalette({..._colors, ...?colors});

  /// Linearly interpolates between two palettes.
  static AstryxPalette lerp(AstryxPalette a, AstryxPalette b, double t) {
    final result = <AstryxColorToken, Color>{};
    for (final token in AstryxColorToken.values) {
      final start = a.maybeResolve(token);
      final end = b.maybeResolve(token);
      final color = Color.lerp(start, end, t);
      if (color != null) {
        result[token] = color;
      }
    }
    return AstryxPalette(result);
  }

  @override
  bool operator ==(Object other) =>
      other is AstryxPalette && mapEquals(other._colors, _colors);

  @override
  int get hashCode => Object.hashAll(
    AstryxColorToken.values.map((token) => _colors[token]),
  );

__GETTERS__
}

/// A complete Astryx theme: semantic colors plus the shared foundations.
///
/// The data is immutable and also registered as a Material [ThemeExtension], so
/// both `AstryxTheme.of(context)` and
/// `Theme.of(context).extension<AstryxThemeData>()` resolve the same values.
/// Use [toThemeData] to bridge into the Material widget tree.
@immutable
class AstryxThemeData extends ThemeExtension<AstryxThemeData> {
  /// Creates a theme.
  const AstryxThemeData({
    required this.name,
    required this.brightness,
    required this.palette,
    required this.typography,
    required this.motion,
    required this.radius,
    required this.shadows,
    required this.spacing,
  });

  /// The theme's machine name, e.g. `butter`.
  final String name;

  /// Whether this variant draws light or dark surfaces.
  final Brightness brightness;

  /// The resolved semantic colors.
  final AstryxPalette palette;

  /// The type ladder and font families.
  final AstryxTypography typography;

  /// The motion durations and easing.
  final AstryxMotion motion;

  /// The corner-radius scale.
  final AstryxRadius radius;

  /// The elevation and state-ring shadows.
  final AstryxShadows shadows;

  /// The spacing scale.
  final AstryxSpacing spacing;

  /// Whether this is the dark variant.
  bool get isDark => brightness == Brightness.dark;

  /// Whether this is the light variant.
  bool get isLight => brightness == Brightness.light;

  @override
  AstryxThemeData copyWith({
    String? name,
    Brightness? brightness,
    AstryxPalette? palette,
    AstryxTypography? typography,
    AstryxMotion? motion,
    AstryxRadius? radius,
    AstryxShadows? shadows,
    AstryxSpacing? spacing,
  }) {
    return AstryxThemeData(
      name: name ?? this.name,
      brightness: brightness ?? this.brightness,
      palette: palette ?? this.palette,
      typography: typography ?? this.typography,
      motion: motion ?? this.motion,
      radius: radius ?? this.radius,
      shadows: shadows ?? this.shadows,
      spacing: spacing ?? this.spacing,
    );
  }

  @override
  AstryxThemeData lerp(covariant AstryxThemeData? other, double t) {
    if (other == null) {
      return this;
    }
    return AstryxThemeData(
      name: t < 0.5 ? name : other.name,
      brightness: t < 0.5 ? brightness : other.brightness,
      palette: AstryxPalette.lerp(palette, other.palette, t),
      typography: AstryxTypography.lerp(typography, other.typography, t),
      motion: AstryxMotion.lerp(motion, other.motion, t),
      radius: AstryxRadius.lerp(radius, other.radius, t),
      shadows: AstryxShadows.lerp(shadows, other.shadows, t),
      spacing: AstryxSpacing.lerp(spacing, other.spacing, t),
    );
  }

  /// Returns the same theme with [brightness] switched.
  ///
  /// Palettes are authored per brightness, so the caller is responsible for
  /// passing a palette that matches the requested brightness — normally by
  /// selecting a sibling theme variant.
  AstryxThemeData withBrightness(Brightness brightness) =>
      copyWith(brightness: brightness);

  /// Bridges this Astryx theme into a Material [ThemeData].
  ///
  /// The bridge maps the semantic tokens onto Material's [ColorScheme],
  /// [TextTheme] and component themes so stock Material widgets pick up the
  /// Astryx look. The original token set is attached as a [ThemeExtension] for
  /// code that needs more than Material exposes.
  ThemeData toThemeData() {
    final p = palette;
    final t = typography;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: p.accent,
      onPrimary: p.onAccent,
      secondary: p.textAccent,
      onSecondary: p.onAccent,
      tertiary: p.accent,
      onTertiary: p.onAccent,
      error: p.error,
      onError: p.onError,
      surface: p.backgroundSurface,
      onSurface: p.textPrimary,
      surfaceDim: p.backgroundMuted,
      surfaceBright: p.backgroundSurface,
      surfaceContainerLowest: p.backgroundBody,
      surfaceContainerLow: p.backgroundSurface,
      surfaceContainer: p.backgroundCard,
      surfaceContainerHigh: p.backgroundCard,
      surfaceContainerHighest: p.backgroundPopover,
      onSurfaceVariant: p.textSecondary,
      outline: p.borderControl,
      outlineVariant: p.border,
      shadow: p.shadow,
      scrim: p.overlay,
      inverseSurface: p.backgroundInverted,
      onInverseSurface: p.onAccent,
      inversePrimary: p.accentMuted,
      surfaceTint: p.accent,
    );

    final textTheme = TextTheme(
      displayLarge: t.display1.copyWith(color: p.textPrimary),
      displayMedium: t.display2.copyWith(color: p.textPrimary),
      displaySmall: t.display3.copyWith(color: p.textPrimary),
      headlineLarge: t.display4.copyWith(color: p.textPrimary),
      headlineMedium: t.display5.copyWith(color: p.textPrimary),
      headlineSmall: t.heading1.copyWith(color: p.textPrimary),
      titleLarge: t.heading2.copyWith(color: p.textPrimary),
      titleMedium: t.heading3.copyWith(color: p.textPrimary),
      titleSmall: t.heading4.copyWith(color: p.textPrimary),
      bodyLarge: t.bodyLarge.copyWith(color: p.textPrimary),
      bodyMedium: t.body.copyWith(color: p.textPrimary),
      bodySmall: t.bodySmall.copyWith(color: p.textSecondary),
      labelLarge: t.label.copyWith(color: p.textPrimary),
      labelMedium: t.labelSmall.copyWith(color: p.textSecondary),
      labelSmall: t.caption.copyWith(color: p.textSecondary),
    );

    final outlineBorder = OutlineInputBorder(
      borderRadius: radius.elementRadius,
      borderSide: BorderSide(color: p.borderControl),
    );
    final focusedBorder = OutlineInputBorder(
      borderRadius: radius.elementRadius,
      borderSide: BorderSide(color: p.accent, width: 2),
    );

    return ThemeData(
      brightness: brightness,
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.backgroundBody,
      canvasColor: p.backgroundBody,
      dividerColor: p.border,
      primaryColor: p.accent,
      textTheme: textTheme,
      iconTheme: IconThemeData(color: p.iconPrimary, size: 20),
      primaryIconTheme: IconThemeData(color: p.iconPrimary),
      dividerTheme: DividerThemeData(
        color: p.border,
        thickness: 1,
        space: 1,
      ),
      appBarTheme: AppBarThemeData(
        backgroundColor: p.backgroundSurface,
        foregroundColor: p.textPrimary,
        surfaceTintColor: AstryxColors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: t.heading4.copyWith(color: p.textPrimary),
        iconTheme: IconThemeData(color: p.iconPrimary),
      ),
      cardTheme: CardThemeData(
        color: p.backgroundCard,
        surfaceTintColor: AstryxColors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: radius.containerRadius,
          side: BorderSide(color: p.border),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.backgroundPopover,
        surfaceTintColor: AstryxColors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: radius.pageRadius),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.backgroundSurface,
        modalBackgroundColor: p.backgroundSurface,
        surfaceTintColor: AstryxColors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: radius.pageRadius),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: p.backgroundMuted,
        contentPadding: EdgeInsets.symmetric(
          horizontal: spacing.s2 + spacing.s05,
          vertical: spacing.s2,
        ),
        hintStyle: t.body.copyWith(color: p.textSecondary),
        labelStyle: t.body.copyWith(color: p.textSecondary),
        errorStyle: t.caption.copyWith(color: p.textError),
        border: outlineBorder,
        enabledBorder: outlineBorder,
        focusedBorder: focusedBorder,
        errorBorder: OutlineInputBorder(
          borderRadius: radius.elementRadius,
          borderSide: BorderSide(color: p.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: radius.elementRadius,
          borderSide: BorderSide(color: p.error, width: 2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.accent,
          foregroundColor: p.onAccent,
          disabledBackgroundColor: p.backgroundMuted,
          disabledForegroundColor: p.textDisabled,
          minimumSize: const Size(0, 40),
          padding: EdgeInsets.symmetric(horizontal: spacing.s3),
          shape: RoundedRectangleBorder(borderRadius: radius.elementRadius),
          textStyle: t.label.copyWith(color: p.onAccent),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: p.backgroundSurface,
          foregroundColor: p.textPrimary,
          disabledBackgroundColor: p.backgroundMuted,
          disabledForegroundColor: p.textDisabled,
          minimumSize: const Size(0, 40),
          elevation: 0,
          padding: EdgeInsets.symmetric(horizontal: spacing.s3),
          shape: RoundedRectangleBorder(
            borderRadius: radius.elementRadius,
            side: BorderSide(color: p.borderControl),
          ),
          textStyle: t.label.copyWith(color: p.textPrimary),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.textPrimary,
          disabledForegroundColor: p.textDisabled,
          minimumSize: const Size(0, 40),
          padding: EdgeInsets.symmetric(horizontal: spacing.s3),
          side: BorderSide(color: p.borderControl),
          shape: RoundedRectangleBorder(borderRadius: radius.elementRadius),
          textStyle: t.label.copyWith(color: p.textPrimary),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.textAccent,
          disabledForegroundColor: p.textDisabled,
          minimumSize: const Size(0, 40),
          padding: EdgeInsets.symmetric(horizontal: spacing.s2),
          shape: RoundedRectangleBorder(borderRadius: radius.elementRadius),
          textStyle: t.label.copyWith(color: p.textAccent),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: p.accent,
        foregroundColor: p.onAccent,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(borderRadius: radius.fullRadius),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: p.accent,
        selectionColor: p.accentMuted,
        selectionHandleColor: p.accent,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.backgroundInverted,
        contentTextStyle: t.body.copyWith(color: p.onAccent),
        actionTextColor: p.accent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: radius.elementRadius),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: p.backgroundInverted,
          borderRadius: radius.innerRadius,
        ),
        textStyle: t.caption.copyWith(color: p.onAccent),
      ),
      extensions: <ThemeExtension<dynamic>>[this],
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AstryxThemeData &&
      other.name == name &&
      other.brightness == brightness &&
      other.palette == palette &&
      other.typography == typography &&
      other.motion == motion &&
      other.radius == radius &&
      other.shadows == shadows &&
      other.spacing == spacing;

  @override
  int get hashCode => Object.hash(
    name,
    brightness,
    palette,
    typography,
    motion,
    radius,
    shadows,
    spacing,
  );
}
'''

out = template.replace('__ENUM__', ENUM).replace('__GETTERS__', GETTERS)
(ROOT / 'lib/src/themes/astryx_theme_data.dart').parent.mkdir(parents=True, exist_ok=True)
(ROOT / 'lib/src/themes/astryx_theme_data.dart').write_text(out)
print('wrote astryx_theme_data.dart')
