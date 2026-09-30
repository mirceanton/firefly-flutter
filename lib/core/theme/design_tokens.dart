import 'package:material_ui/material_ui.dart';

/// Broadsheet spacing scale — use these instead of inline magic numbers.
class AppSpacing {
  AppSpacing._();

  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
}

/// Sharp, minimal corner radii — nothing pill-shaped or fully circular.
class AppRadius {
  AppRadius._();

  static const small = 1.0;
  static const medium = 2.0;
  static const large = 4.0;

  static const smallRadius = Radius.circular(small);
  static const mediumRadius = Radius.circular(medium);
  static const largeRadius = Radius.circular(large);

  static const smallBorder = BorderRadius.all(smallRadius);
  static const mediumBorder = BorderRadius.all(mediumRadius);
  static const largeBorder = BorderRadius.all(largeRadius);
}

/// Elevation shadows: soft ink-tinted in light, hairline + ambient darkness
/// in dark — values from the Broadsheet handoff spec.
class AppShadows {
  AppShadows._();

  static List<BoxShadow> sm(Brightness brightness) =>
      brightness == Brightness.light
      ? const [
          BoxShadow(
            color: Color(0x242D2B2B),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ]
      : const [
          BoxShadow(
            color: Color(0x73000000),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ];

  static List<BoxShadow> md(Brightness brightness) =>
      brightness == Brightness.light
      ? const [
          BoxShadow(
            color: Color(0x292D2B2B),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ]
      : const [
          BoxShadow(
            color: Color(0x80000000),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ];

  static List<BoxShadow> lg(Brightness brightness) =>
      brightness == Brightness.light
      ? const [
          BoxShadow(
            color: Color(0x382D2B2B),
            blurRadius: 32,
            offset: Offset(0, 12),
          ),
        ]
      : const [
          BoxShadow(
            color: Color(0x8C000000),
            blurRadius: 48,
            offset: Offset(0, 20),
          ),
        ];
}
