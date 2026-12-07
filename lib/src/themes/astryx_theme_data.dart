// Copyright (c) Meta Platforms, Inc. and affiliates.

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
  accent('accent'),
  accentMuted('accent-muted'),
  backgroundBlue('background-blue'),
  backgroundBody('background-body'),
  backgroundCard('background-card'),
  backgroundCyan('background-cyan'),
  backgroundErrorInverted('background-error-inverted'),
  backgroundGray('background-gray'),
  backgroundGreen('background-green'),
  backgroundInverted('background-inverted'),
  backgroundMuted('background-muted'),
  backgroundOrange('background-orange'),
  backgroundPink('background-pink'),
  backgroundPopover('background-popover'),
  backgroundPurple('background-purple'),
  backgroundRed('background-red'),
  backgroundSurface('background-surface'),
  backgroundTeal('background-teal'),
  backgroundYellow('background-yellow'),
  border('border'),
  borderBlue('border-blue'),
  borderControl('border-control'),
  borderCyan('border-cyan'),
  borderEmphasized('border-emphasized'),
  borderGray('border-gray'),
  borderGreen('border-green'),
  borderOrange('border-orange'),
  borderPink('border-pink'),
  borderPurple('border-purple'),
  borderRed('border-red'),
  borderTeal('border-teal'),
  borderYellow('border-yellow'),
  error('error'),
  errorMuted('error-muted'),
  iconAccent('icon-accent'),
  iconBlue('icon-blue'),
  iconCyan('icon-cyan'),
  iconDisabled('icon-disabled'),
  iconGray('icon-gray'),
  iconGreen('icon-green'),
  iconOrange('icon-orange'),
  iconPink('icon-pink'),
  iconPrimary('icon-primary'),
  iconPurple('icon-purple'),
  iconRed('icon-red'),
  iconSecondary('icon-secondary'),
  iconTeal('icon-teal'),
  iconYellow('icon-yellow'),
  info('info'),
  infoMuted('info-muted'),
  neutral('neutral'),
  onAccent('on-accent'),
  onDark('on-dark'),
  onError('on-error'),
  onErrorMuted('on-error-muted'),
  onInfo('on-info'),
  onInfoMuted('on-info-muted'),
  onLight('on-light'),
  onSuccess('on-success'),
  onSuccessMuted('on-success-muted'),
  onWarning('on-warning'),
  onWarningMuted('on-warning-muted'),
  overlay('overlay'),
  overlayHover('overlay-hover'),
  overlayPressed('overlay-pressed'),
  shadow('shadow'),
  skeleton('skeleton'),
  success('success'),
  successMuted('success-muted'),
  textAccent('text-accent'),
  textBlue('text-blue'),
  textCyan('text-cyan'),
  textDisabled('text-disabled'),
  textError('text-error'),
  textGray('text-gray'),
  textGreen('text-green'),
  textInfo('text-info'),
  textOrange('text-orange'),
  textPink('text-pink'),
  textPrimary('text-primary'),
  textPurple('text-purple'),
  textRed('text-red'),
  textSecondary('text-secondary'),
  textSuccess('text-success'),
  textTeal('text-teal'),
  textWarning('text-warning'),
  textYellow('text-yellow'),
  tintHover('tint-hover'),
  warning('warning'),
  warningMuted('warning-muted');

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
  int get hashCode =>
      Object.hashAll(AstryxColorToken.values.map((token) => _colors[token]));

  Color get accent => resolve(AstryxColorToken.accent);
  Color get accentMuted => resolve(AstryxColorToken.accentMuted);
  Color get backgroundBlue => resolve(AstryxColorToken.backgroundBlue);
  Color get backgroundBody => resolve(AstryxColorToken.backgroundBody);
  Color get backgroundCard => resolve(AstryxColorToken.backgroundCard);
  Color get backgroundCyan => resolve(AstryxColorToken.backgroundCyan);
  Color get backgroundErrorInverted =>
      resolve(AstryxColorToken.backgroundErrorInverted);
  Color get backgroundGray => resolve(AstryxColorToken.backgroundGray);
  Color get backgroundGreen => resolve(AstryxColorToken.backgroundGreen);
  Color get backgroundInverted => resolve(AstryxColorToken.backgroundInverted);
  Color get backgroundMuted => resolve(AstryxColorToken.backgroundMuted);
  Color get backgroundOrange => resolve(AstryxColorToken.backgroundOrange);
  Color get backgroundPink => resolve(AstryxColorToken.backgroundPink);
  Color get backgroundPopover => resolve(AstryxColorToken.backgroundPopover);
  Color get backgroundPurple => resolve(AstryxColorToken.backgroundPurple);
  Color get backgroundRed => resolve(AstryxColorToken.backgroundRed);
  Color get backgroundSurface => resolve(AstryxColorToken.backgroundSurface);
  Color get backgroundTeal => resolve(AstryxColorToken.backgroundTeal);
  Color get backgroundYellow => resolve(AstryxColorToken.backgroundYellow);
  Color get border => resolve(AstryxColorToken.border);
  Color get borderBlue => resolve(AstryxColorToken.borderBlue);
  Color get borderControl => resolve(AstryxColorToken.borderControl);
  Color get borderCyan => resolve(AstryxColorToken.borderCyan);
  Color get borderEmphasized => resolve(AstryxColorToken.borderEmphasized);
  Color get borderGray => resolve(AstryxColorToken.borderGray);
  Color get borderGreen => resolve(AstryxColorToken.borderGreen);
  Color get borderOrange => resolve(AstryxColorToken.borderOrange);
  Color get borderPink => resolve(AstryxColorToken.borderPink);
  Color get borderPurple => resolve(AstryxColorToken.borderPurple);
  Color get borderRed => resolve(AstryxColorToken.borderRed);
  Color get borderTeal => resolve(AstryxColorToken.borderTeal);
  Color get borderYellow => resolve(AstryxColorToken.borderYellow);
  Color get error => resolve(AstryxColorToken.error);
  Color get errorMuted => resolve(AstryxColorToken.errorMuted);
  Color get iconAccent => resolve(AstryxColorToken.iconAccent);
  Color get iconBlue => resolve(AstryxColorToken.iconBlue);
  Color get iconCyan => resolve(AstryxColorToken.iconCyan);
  Color get iconDisabled => resolve(AstryxColorToken.iconDisabled);
  Color get iconGray => resolve(AstryxColorToken.iconGray);
  Color get iconGreen => resolve(AstryxColorToken.iconGreen);
  Color get iconOrange => resolve(AstryxColorToken.iconOrange);
  Color get iconPink => resolve(AstryxColorToken.iconPink);
  Color get iconPrimary => resolve(AstryxColorToken.iconPrimary);
  Color get iconPurple => resolve(AstryxColorToken.iconPurple);
  Color get iconRed => resolve(AstryxColorToken.iconRed);
  Color get iconSecondary => resolve(AstryxColorToken.iconSecondary);
  Color get iconTeal => resolve(AstryxColorToken.iconTeal);
  Color get iconYellow => resolve(AstryxColorToken.iconYellow);
  Color get info => resolve(AstryxColorToken.info);
  Color get infoMuted => resolve(AstryxColorToken.infoMuted);
  Color get neutral => resolve(AstryxColorToken.neutral);
  Color get onAccent => resolve(AstryxColorToken.onAccent);
  Color get onDark => resolve(AstryxColorToken.onDark);
  Color get onError => resolve(AstryxColorToken.onError);
  Color get onErrorMuted => resolve(AstryxColorToken.onErrorMuted);
  Color get onInfo => resolve(AstryxColorToken.onInfo);
  Color get onInfoMuted => resolve(AstryxColorToken.onInfoMuted);
  Color get onLight => resolve(AstryxColorToken.onLight);
  Color get onSuccess => resolve(AstryxColorToken.onSuccess);
  Color get onSuccessMuted => resolve(AstryxColorToken.onSuccessMuted);
  Color get onWarning => resolve(AstryxColorToken.onWarning);
  Color get onWarningMuted => resolve(AstryxColorToken.onWarningMuted);
  Color get overlay => resolve(AstryxColorToken.overlay);
  Color get overlayHover => resolve(AstryxColorToken.overlayHover);
  Color get overlayPressed => resolve(AstryxColorToken.overlayPressed);
  Color get shadow => resolve(AstryxColorToken.shadow);
  Color get skeleton => resolve(AstryxColorToken.skeleton);
  Color get success => resolve(AstryxColorToken.success);
  Color get successMuted => resolve(AstryxColorToken.successMuted);
  Color get textAccent => resolve(AstryxColorToken.textAccent);
  Color get textBlue => resolve(AstryxColorToken.textBlue);
  Color get textCyan => resolve(AstryxColorToken.textCyan);
  Color get textDisabled => resolve(AstryxColorToken.textDisabled);
  Color get textError => resolve(AstryxColorToken.textError);
  Color get textGray => resolve(AstryxColorToken.textGray);
  Color get textGreen => resolve(AstryxColorToken.textGreen);
  Color get textInfo => resolve(AstryxColorToken.textInfo);
  Color get textOrange => resolve(AstryxColorToken.textOrange);
  Color get textPink => resolve(AstryxColorToken.textPink);
  Color get textPrimary => resolve(AstryxColorToken.textPrimary);
  Color get textPurple => resolve(AstryxColorToken.textPurple);
  Color get textRed => resolve(AstryxColorToken.textRed);
  Color get textSecondary => resolve(AstryxColorToken.textSecondary);
  Color get textSuccess => resolve(AstryxColorToken.textSuccess);
  Color get textTeal => resolve(AstryxColorToken.textTeal);
  Color get textWarning => resolve(AstryxColorToken.textWarning);
  Color get textYellow => resolve(AstryxColorToken.textYellow);
  Color get tintHover => resolve(AstryxColorToken.tintHover);
  Color get warning => resolve(AstryxColorToken.warning);
  Color get warningMuted => resolve(AstryxColorToken.warningMuted);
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
      dividerTheme: DividerThemeData(color: p.border, thickness: 1, space: 1),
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
