// Copyright (c) Meta Platforms, Inc. and affiliates.

import 'package:astryx/astryx.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('Astryx theme registry', () {
    test('ships all seven themes', () {
      expect(AstryxThemeVariant.values, hasLength(7));
      expect(
        AstryxThemeVariant.values.map((variant) => variant.name),
        containsAll(<String>[
          'butter',
          'chocolate',
          'gothic',
          'matcha',
          'neutral',
          'stone',
          'y2k',
        ]),
      );
    });

    test('every variant resolves a complete palette', () {
      for (final variant in AstryxThemeVariant.values) {
        for (final data in <AstryxThemeData>[variant.light, variant.dark]) {
          expect(
            data.palette.colors.keys.toSet(),
            AstryxColorToken.values.toSet(),
            reason: '${variant.name} ${data.brightness} is missing tokens',
          );
        }
      }
    });

    test('gothic is dark-only and the rest have light and dark', () {
      expect(AstryxThemeVariant.gothic.light, AstryxThemeVariant.gothic.dark);
      expect(AstryxThemeVariant.gothic.supportsBrightnessVariants, isFalse);
      for (final variant in AstryxThemeVariant.values) {
        if (variant == AstryxThemeVariant.gothic) {
          continue;
        }
        expect(variant.supportsBrightnessVariants, isTrue);
        expect(variant.light.brightness, Brightness.light);
        expect(variant.dark.brightness, Brightness.dark);
      }
    });
  });

  group('Token values match the web theme sources', () {
    test('neutral body and accent', () {
      expect(
        AstryxThemes.neutral.palette.backgroundBody,
        const Color(0xFFF1F1F1),
      );
      expect(
        AstryxThemes.neutralDark.palette.backgroundBody,
        const Color(0xFF1B1B1B),
      );
      expect(AstryxThemes.neutral.palette.accent, const Color(0xFF1B1B1B));
      expect(AstryxThemes.neutralDark.palette.accent, const Color(0xFFF1F1F1));
    });

    test('butter accent and translucent border', () {
      expect(AstryxThemes.butter.palette.accent, const Color(0xFF225BFF));
      expect(AstryxThemes.butterDark.palette.accent, const Color(0xFFFDEE8C));
      expect(AstryxThemes.butter.palette.border, const Color(0xFFE5E3D4));
      expect(AstryxThemes.butterDark.palette.border, const Color(0x1AF3F2E2));
    });

    test('gothic is the light-on-dark palette', () {
      expect(
        AstryxThemes.gothic.palette.backgroundBody,
        const Color(0xFF101314),
      );
      expect(AstryxThemes.gothic.palette.textPrimary, const Color(0xFFE8F1F6));
    });

    test('resolves var() references to real colors', () {
      // butter --color-info-muted is var(--color-background-blue).
      expect(
        AstryxThemes.butter.palette.infoMuted,
        AstryxThemes.butter.palette.backgroundBlue,
      );
      expect(
        AstryxThemes.y2k.palette.onSuccessMuted,
        AstryxThemes.y2k.palette.textGreen,
      );
    });
  });

  group('Material bridge', () {
    test('maps semantic tokens onto the ColorScheme', () {
      final data = AstryxThemes.chocolate;
      final material = data.toThemeData();

      expect(material.brightness, Brightness.light);
      expect(material.colorScheme.primary, data.palette.accent);
      expect(material.colorScheme.onPrimary, data.palette.onAccent);
      expect(material.colorScheme.error, data.palette.error);
      expect(material.scaffoldBackgroundColor, data.palette.backgroundBody);
      expect(material.colorScheme.surface, data.palette.backgroundSurface);
      expect(material.extension<AstryxThemeData>(), data);
    });

    test('keeps the dark brightness on dark variants', () {
      final data = AstryxThemes.stoneDark;
      final material = data.toThemeData();
      expect(material.brightness, Brightness.dark);
      expect(material.colorScheme.brightness, Brightness.dark);
    });

    test('bridges every built-in theme without assertions', () {
      for (final variant in AstryxThemeVariant.values) {
        for (final data in <AstryxThemeData>[variant.light, variant.dark]) {
          final material = data.toThemeData();
          expect(material.brightness, data.brightness);
          expect(material.extension<AstryxThemeData>(), data);
        }
      }
    });
  });

  group('Layers', () {
    test('resolve body, card and popover surfaces', () {
      const data = AstryxThemes.neutral;
      expect(
        data.layer(AstryxLayerLevel.base).background,
        data.palette.backgroundBody,
      );
      expect(
        data.layer(AstryxLayerLevel.raised).background,
        data.palette.backgroundCard,
      );
      expect(
        data.layer(AstryxLayerLevel.overlay).background,
        data.palette.backgroundPopover,
      );
    });

    testWidgets('InheritedWidget exposes the nearest layer', (tester) async {
      late AstryxLayerColors colors;
      await tester.pumpWidget(
        AstryxTheme(
          data: AstryxThemes.neutral,
          child: AstryxLayer(
            level: AstryxLayerLevel.overlay,
            child: Builder(
              builder: (context) {
                colors = context.astryxLayerColors;
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );
      expect(colors.background, AstryxThemes.neutral.palette.backgroundPopover);
    });
  });

  group('Typography', () {
    test('matches the web font-size pins', () {
      // Display 1 (`5xl`) and `lg` are pinned by packages/themes tests.
      expect(AstryxThemes.butter.typography.scale.xl5, 53);
      expect(AstryxThemes.butter.typography.scale.lg, 20);
      expect(AstryxThemes.chocolate.typography.scale.xl5, 42);
      expect(AstryxThemes.chocolate.typography.scale.lg, 19);
      expect(AstryxThemes.neutral.typography.scale.xl5, 42);
      expect(AstryxThemes.neutral.typography.scale.lg, 19);
      expect(AstryxThemes.stone.typography.scale.xl5, 53);
      expect(AstryxThemes.stone.typography.scale.lg, 20);
    });

    test('adapts the body size for coarse pointers', () {
      final adapted = AstryxThemes.butter.typography.scale
          .adaptForCoarsePointer();
      expect(adapted.base, 16);
      expect(adapted.xl5, closeTo(53, 0.001));
    });
  });

  group('Interpolation', () {
    test('lerps colors between light and dark', () {
      final data = AstryxThemes.butter.lerp(AstryxThemes.butterDark, 0.5);
      expect(
        data.palette.backgroundBody,
        Color.lerp(
          AstryxThemes.butter.palette.backgroundBody,
          AstryxThemes.butterDark.palette.backgroundBody,
          0.5,
        ),
      );
      expect(data.brightness, Brightness.dark);
    });
  });

  group('Provider widget', () {
    testWidgets('AstryxTheme.of resolves the provided data', (tester) async {
      AstryxThemeData? captured;
      await tester.pumpWidget(
        AstryxTheme(
          data: AstryxThemes.matcha,
          child: Builder(
            builder: (context) {
              captured = AstryxTheme.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(captured, AstryxThemes.matcha);
    });
  });
}
