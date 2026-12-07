// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:flutter/widgets.dart';

import '../../motion/tokens.dart';
import '../../layout/border_radius.dart';
import '../../styles/shadows.dart';
import '../../layout/spacing.dart';
import '../../type/styles.dart';
import '../astryx_theme_data.dart';

/// The Astryx `gothic` theme.
///
/// Generated from `packages/themes/gothic/src/gothicTheme.ts`. Each variant
/// is a complete, immutable token set; components should read tokens through
/// [AstryxThemeData] rather than hard-coding values.
abstract final class GothicTheme {
  /// The theme's machine name.
  static const String name = 'gothic';

  /// The dark variant.
  static const AstryxThemeData dark = AstryxThemeData(
    name: name,
    brightness: Brightness.dark,
    palette: AstryxPalette({
      AstryxColorToken.accent: Color(0xFFE8F1F6),
      AstryxColorToken.accentMuted: Color(0x20E8F1F6),
      AstryxColorToken.backgroundBlue: Color(0xFFA3B5D6),
      AstryxColorToken.backgroundBody: Color(0xFF101314),
      AstryxColorToken.backgroundCard: Color(0xFF191D20),
      AstryxColorToken.backgroundCyan: Color(0xFFA3C2CF),
      AstryxColorToken.backgroundErrorInverted: Color(0xFF825E59),
      AstryxColorToken.backgroundGray: Color(0xFF3E454B),
      AstryxColorToken.backgroundGreen: Color(0xFFB3C79A),
      AstryxColorToken.backgroundInverted: Color(0xFFE8F1F6),
      AstryxColorToken.backgroundMuted: Color(0xFF24292D),
      AstryxColorToken.backgroundOrange: Color(0xFFD3B89A),
      AstryxColorToken.backgroundPink: Color(0xFFC89AAB),
      AstryxColorToken.backgroundPopover: Color(0xFF24292D),
      AstryxColorToken.backgroundPurple: Color(0xFFB29BC4),
      AstryxColorToken.backgroundRed: Color(0xFFC6A6A2),
      AstryxColorToken.backgroundSurface: Color(0xFF101314),
      AstryxColorToken.backgroundTeal: Color(0xFFA3C2B6),
      AstryxColorToken.backgroundYellow: Color(0xFFD3C490),
      AstryxColorToken.border: Color(0x1AE8F1F6),
      AstryxColorToken.borderBlue: Color(0xFF8696B8),
      AstryxColorToken.borderControl: Color(0xFF687279),
      AstryxColorToken.borderCyan: Color(0xFF86A4B1),
      AstryxColorToken.borderEmphasized: Color(0xFF495056),
      AstryxColorToken.borderGray: Color(0xFF5E676E),
      AstryxColorToken.borderGreen: Color(0xFF96A880),
      AstryxColorToken.borderOrange: Color(0xFFB6987D),
      AstryxColorToken.borderPink: Color(0xFFAA7D8E),
      AstryxColorToken.borderPurple: Color(0xFF947DA6),
      AstryxColorToken.borderRed: Color(0xFFA48581),
      AstryxColorToken.borderTeal: Color(0xFF86A499),
      AstryxColorToken.borderYellow: Color(0xFFB6A775),
      AstryxColorToken.error: Color(0xFFC6A6A2),
      AstryxColorToken.errorMuted: Color(0xFFC6A6A2),
      AstryxColorToken.iconAccent: Color(0xFFE8F1F6),
      AstryxColorToken.iconBlue: Color(0xFF2A3B6E),
      AstryxColorToken.iconCyan: Color(0xFF2A5E75),
      AstryxColorToken.iconDisabled: Color(0xFF495056),
      AstryxColorToken.iconGray: Color(0xFFE8F1F6),
      AstryxColorToken.iconGreen: Color(0xFF3A5E2C),
      AstryxColorToken.iconOrange: Color(0xFF8A4818),
      AstryxColorToken.iconPink: Color(0xFF8D2D4C),
      AstryxColorToken.iconPrimary: Color(0xFFE8F1F6),
      AstryxColorToken.iconPurple: Color(0xFF5A2370),
      AstryxColorToken.iconRed: Color(0xFF5E3A35),
      AstryxColorToken.iconSecondary: Color(0xFF96A0AB),
      AstryxColorToken.iconTeal: Color(0xFF1F5E52),
      AstryxColorToken.iconYellow: Color(0xFF876515),
      AstryxColorToken.info: Color(0xFF8AA1D8),
      AstryxColorToken.infoMuted: Color(0xFFA3B5D6),
      AstryxColorToken.neutral: Color(0x1AE8F1F6),
      AstryxColorToken.onAccent: Color(0xFF101314),
      AstryxColorToken.onDark: Color(0xFFE8F1F6),
      AstryxColorToken.onError: Color(0xFF101314),
      AstryxColorToken.onErrorMuted: Color(0xFF4A2520),
      AstryxColorToken.onInfo: Color(0xFF101314),
      AstryxColorToken.onInfoMuted: Color(0xFF1F2C54),
      AstryxColorToken.onLight: Color(0xFF101314),
      AstryxColorToken.onSuccess: Color(0xFF101314),
      AstryxColorToken.onSuccessMuted: Color(0xFF244023),
      AstryxColorToken.onWarning: Color(0xFF101314),
      AstryxColorToken.onWarningMuted: Color(0xFF573F0B),
      AstryxColorToken.overlay: Color(0xCC101314),
      AstryxColorToken.overlayHover: Color(0x0DE8F1F6),
      AstryxColorToken.overlayPressed: Color(0x1AE8F1F6),
      AstryxColorToken.shadow: Color(0x4D000000),
      AstryxColorToken.skeleton: Color(0xFF495056),
      AstryxColorToken.success: Color(0xFFB3C79A),
      AstryxColorToken.successMuted: Color(0xFFB3C79A),
      AstryxColorToken.textAccent: Color(0xFFE8F1F6),
      AstryxColorToken.textBlue: Color(0xFF1F2C54),
      AstryxColorToken.textCyan: Color(0xFF204858),
      AstryxColorToken.textDisabled: Color(0xFF495056),
      AstryxColorToken.textError: Color(0xFFC6A6A2),
      AstryxColorToken.textGray: Color(0xFFE8F1F6),
      AstryxColorToken.textGreen: Color(0xFF244023),
      AstryxColorToken.textInfo: Color(0xFFA3B5D6),
      AstryxColorToken.textOrange: Color(0xFF6E3812),
      AstryxColorToken.textPink: Color(0xFF5C182F),
      AstryxColorToken.textPrimary: Color(0xFFE8F1F6),
      AstryxColorToken.textPurple: Color(0xFF481B58),
      AstryxColorToken.textRed: Color(0xFF4A2520),
      AstryxColorToken.textSecondary: Color(0xFF96A0AB),
      AstryxColorToken.textSuccess: Color(0xFFB3C79A),
      AstryxColorToken.textTeal: Color(0xFF174A40),
      AstryxColorToken.textWarning: Color(0xFFD3C490),
      AstryxColorToken.textYellow: Color(0xFF573F0B),
      AstryxColorToken.tintHover: Color(0xFFFFFFFF),
      AstryxColorToken.warning: Color(0xFFD3C490),
      AstryxColorToken.warningMuted: Color(0xFFD3C490),
    }),
    typography: AstryxTypography(
      scale: AstryxTypeScale(base: 16, ratio: 1.25),
      bodyFamily: 'Fustat',
      bodyFallbacks: '-apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif',
      headingFamily: 'Fustat',
      headingFallbacks: '-apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif',
      headingWeights: <int, FontWeight>{3: FontWeight.bold, 4: FontWeight.bold},
      codeFamily: 'JetBrains Mono',
      codeFallbacks: '"SF Mono", Monaco, Consolas, monospace',
    ),
    motion: AstryxMotion(
      fast: Duration(milliseconds: 150),
      medium: Duration(milliseconds: 350),
      slow: Duration(milliseconds: 800),
      ratio: 0.75,
    ),
    radius: AstryxRadius(
      none: 0,
      inner: 4,
      element: 8,
      container: 12,
      page: 24,
      chat: 28,
      full: 9999,
    ),
    shadows: AstryxShadows(
      low: <AstryxShadow>[
        AstryxShadow(
          color: Color(0x33000000),
          offset: Offset(0, 2),
          blurRadius: 4,
          spreadRadius: 0,
        ),
        AstryxShadow(
          color: Color(0x40000000),
          offset: Offset(0, 4),
          blurRadius: 8,
          spreadRadius: 0,
        ),
      ],
      medium: <AstryxShadow>[
        AstryxShadow(
          color: Color(0x33000000),
          offset: Offset(0, 2),
          blurRadius: 4,
          spreadRadius: 0,
        ),
        AstryxShadow(
          color: Color(0x40000000),
          offset: Offset(0, 4),
          blurRadius: 12,
          spreadRadius: 0,
        ),
      ],
      high: <AstryxShadow>[
        AstryxShadow(
          color: Color(0x40000000),
          offset: Offset(0, 4),
          blurRadius: 6,
          spreadRadius: 0,
        ),
        AstryxShadow(
          color: Color(0x4D000000),
          offset: Offset(0, 12),
          blurRadius: 24,
          spreadRadius: 0,
        ),
      ],
      insetHover: <AstryxShadow>[
        AstryxShadow(
          color: Color(0x3096A0AB),
          offset: Offset(0, 0),
          blurRadius: 0,
          spreadRadius: 1,
          inset: true,
        ),
      ],
      insetSelected: <AstryxShadow>[
        AstryxShadow(
          color: Color(0x5096A0AB),
          offset: Offset(0, 0),
          blurRadius: 0,
          spreadRadius: 2,
          inset: true,
        ),
      ],
      insetSuccess: <AstryxShadow>[
        AstryxShadow(
          color: Color(0x50869B72),
          offset: Offset(0, 0),
          blurRadius: 0,
          spreadRadius: 1,
          inset: true,
        ),
      ],
      insetWarning: <AstryxShadow>[
        AstryxShadow(
          color: Color(0x50D3C490),
          offset: Offset(0, 0),
          blurRadius: 0,
          spreadRadius: 1,
          inset: true,
        ),
      ],
      insetError: <AstryxShadow>[
        AstryxShadow(
          color: Color(0x50C6A6A2),
          offset: Offset(0, 0),
          blurRadius: 0,
          spreadRadius: 1,
          inset: true,
        ),
      ],
    ),
    spacing: AstryxSpacing(unit: 6),
  );
}
