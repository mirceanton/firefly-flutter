import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'design_tokens.dart';
import 'firefly_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData light() => _theme(Brightness.light, FireflyColors.light);
  static ThemeData dark() => _theme(Brightness.dark, FireflyColors.dark);

  static ThemeData _theme(Brightness brightness, FireflyColors colors) {
    final isLight = brightness == Brightness.light;
    final colorScheme = isLight
        ? ColorScheme.light(
            brightness: Brightness.light,
            primary: colors.accent,
            onPrimary: Colors.white,
            secondary: colors.accent2,
            onSecondary: Colors.white,
            surface: colors.bg,
            onSurface: colors.text,
            surfaceContainerHighest: colors.surface,
            error: colors.expense,
            onError: Colors.white,
            outline: colors.divider,
          )
        : ColorScheme.dark(
            brightness: Brightness.dark,
            primary: colors.accent,
            onPrimary: const Color(0xFF0A1E26),
            secondary: colors.accent2,
            onSecondary: const Color(0xFF2E0A16),
            surface: colors.bg,
            onSurface: colors.text,
            surfaceContainerHighest: colors.surface,
            error: colors.expense,
            onError: const Color(0xFF2E0A16),
            outline: colors.divider,
          );

    final baseTextTheme = GoogleFonts.sourceSerif4TextTheme(
      ThemeData(brightness: brightness).textTheme,
    ).apply(bodyColor: colors.text, displayColor: colors.text);

    final textTheme = baseTextTheme.copyWith(
      // Display amount (dashboard hero, tx detail hero).
      displayMedium: baseTextTheme.displayMedium?.copyWith(
        fontSize: 42,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.84,
        fontFeatures: const [FontFeature.tabularFigures()],
        height: 1.1,
      ),
      // h2
      headlineLarge: baseTextTheme.headlineLarge?.copyWith(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.48,
      ),
      // h3
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(
        fontSize: 25,
        fontWeight: FontWeight.w600,
      ),
      // Section kicker (h6-style) — apply .toUpperCase() at the call site.
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.04,
        color: colors.text.withValues(alpha: 0.7),
      ),
      // Body
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.55,
      ),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(
        fontSize: 17,
        fontWeight: FontWeight.w400,
        height: 1.4,
      ),
      // Meta / caption
      bodySmall: baseTextTheme.bodySmall?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: colors.text.withValues(alpha: 0.55),
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        fontSize: 17,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.bg,
      textTheme: textTheme,
      fontFamily: GoogleFonts.sourceSerif4().fontFamily,
      extensions: [colors],
      appBarTheme: AppBarTheme(
        backgroundColor: colors.bg,
        foregroundColor: colors.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: textTheme.headlineMedium?.copyWith(fontSize: 20),
        iconTheme: IconThemeData(color: colors.text),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colors.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.mediumBorder,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.divider,
        thickness: 1,
        space: 1,
      ),
      navigationRailTheme: NavigationRailThemeData(backgroundColor: colors.bg),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        border: OutlineInputBorder(
          borderRadius: AppRadius.mediumBorder,
          borderSide: BorderSide(color: colors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.mediumBorder,
          borderSide: BorderSide(color: colors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.mediumBorder,
          borderSide: BorderSide(color: colors.accent, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.mediumBorder,
          borderSide: BorderSide(color: colors.expense),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.accent,
          foregroundColor: isLight ? Colors.white : const Color(0xFF0A1E26),
          minimumSize: const Size(64, 44),
          shape: const RoundedRectangleBorder(
            borderRadius: AppRadius.largeBorder,
          ),
          textStyle: textTheme.titleMedium,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.text,
          side: BorderSide(color: colors.divider),
          minimumSize: const Size(64, 44),
          shape: const RoundedRectangleBorder(
            borderRadius: AppRadius.largeBorder,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: colors.accent),
      ),
      iconTheme: IconThemeData(color: colors.text),
      chipTheme: ChipThemeData(
        backgroundColor: colors.surface,
        side: BorderSide(color: colors.divider),
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.largeBorder,
        ),
        labelStyle: textTheme.bodyMedium?.copyWith(fontSize: 13),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface2,
        modalBarrierColor: Colors.black.withValues(alpha: 0.4),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: AppRadius.largeRadius),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface2,
        barrierColor: Colors.black.withValues(alpha: 0.4),
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.largeBorder,
        ),
        titleTextStyle: textTheme.headlineMedium?.copyWith(fontSize: 20),
      ),
      dividerColor: colors.divider,
    );
  }
}
