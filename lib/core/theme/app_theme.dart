import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_tokens.dart';

/// Single type scale. Screens must use `Theme.of(context).textTheme.*`.
/// copyWith is only for color (and the NOTICE BOARD plaque letterSpacing).
/// Do not override fontSize or fontWeight on screen text.
///
/// Usage:
/// - App bar / section heading: titleLarge
/// - Card / list title: titleMedium
/// - Compact tile / table cell: titleSmall
/// - Body: bodyLarge, bodyMedium, bodySmall
/// - Chip / table header: labelLarge
/// - Caps badge / stamp: labelSmall
/// - Splash: headlineMedium
abstract final class AppTypography {
  static TextStyle style({
    required double size,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double height = 1.4,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      color: color ?? AppColors.textPrimary,
      height: height,
      letterSpacing: letterSpacing,
    ).copyWith(
      fontFamilyFallback: [
        GoogleFonts.notoSansDevanagari().fontFamily ?? 'Noto Sans Devanagari',
      ],
    );
  }

  static TextTheme textThemeFor(AppPalette palette) {
    final heading = palette.textPrimary;
    return TextTheme(
      headlineLarge: style(size: 28, weight: FontWeight.w800, color: heading, letterSpacing: -0.4, height: 1.2),
      headlineMedium: style(size: 22, weight: FontWeight.w700, color: heading, letterSpacing: -0.2, height: 1.25),
      headlineSmall: style(size: 20, weight: FontWeight.w800, color: heading, height: 1.25),
      titleLarge: style(size: 17, weight: FontWeight.w700, color: heading, height: 1.3),
      titleMedium: style(size: 15, weight: FontWeight.w600, color: heading, height: 1.3),
      titleSmall: style(size: 13.5, weight: FontWeight.w600, color: heading, height: 1.3),
      bodyLarge: style(size: 15, color: heading, height: 1.5),
      bodyMedium: style(size: 13.5, color: palette.textSecondary, height: 1.45),
      bodySmall: style(size: 12.5, color: palette.textSecondary, height: 1.4),
      labelLarge: style(size: 13, weight: FontWeight.w600, color: heading, height: 1.2),
      labelMedium: style(size: 12, weight: FontWeight.w600, color: heading, height: 1.2),
      labelSmall: style(
        size: 11,
        weight: FontWeight.w700,
        color: palette.textSecondary,
        letterSpacing: 0.8,
        height: 1.2,
      ),
    );
  }

  static TextTheme get textTheme => textThemeFor(AppPalette.light);
}

abstract final class AppTheme {
  static ThemeData get light => from(AppPalette.light, Brightness.light);
  static ThemeData get dark => from(AppPalette.dark, Brightness.dark);

  static ThemeData from(AppPalette palette, Brightness brightness) {
    final textTheme = AppTypography.textThemeFor(palette);
    final overlay = brightness == Brightness.dark
        ? SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent)
        : SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      visualDensity: VisualDensity.standard,
      fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
      extensions: [palette],
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.gold,
        surface: palette.surface,
        onSurface: palette.textPrimary,
        onSurfaceVariant: palette.textSecondary,
        outline: palette.border,
        brightness: brightness,
      ),
      scaffoldBackgroundColor: palette.background,
      canvasColor: palette.background,
      drawerTheme: DrawerThemeData(
        backgroundColor: palette.surface,
        surfaceTintColor: palette.surface,
      ),
      textTheme: textTheme,
      primaryTextTheme: textTheme.apply(
        bodyColor: AppColors.onPrimary,
        displayColor: AppColors.onPrimary,
      ),
      iconTheme: IconThemeData(
        color: palette.icon,
        size: AppIconSize.md,
      ),
      primaryIconTheme: const IconThemeData(
        color: AppColors.onPrimary,
        size: AppIconSize.md,
      ),
      expansionTileTheme: ExpansionTileThemeData(
        iconColor: palette.icon,
        collapsedIconColor: palette.icon,
        textColor: palette.textPrimary,
        collapsedTextColor: palette.textPrimary,
        backgroundColor: Colors.transparent,
        collapsedBackgroundColor: Colors.transparent,
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: true,
        backgroundColor: palette.surface,
        foregroundColor: palette.textPrimary,
        surfaceTintColor: palette.surface,
        systemOverlayStyle: overlay,
        titleTextStyle: textTheme.titleLarge,
        iconTheme: IconThemeData(color: palette.textPrimary, size: AppIconSize.md),
        actionsIconTheme: IconThemeData(color: palette.textPrimary, size: AppIconSize.md),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: palette.surface,
        surfaceTintColor: palette.surface,
        shape: RoundedRectangleBorder(borderRadius: AppRadii.card),
        margin: EdgeInsets.zero,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: palette.icon,
        textColor: palette.textPrimary,
        titleTextStyle: textTheme.titleMedium,
        subtitleTextStyle: textTheme.bodyMedium,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        elevation: 8,
        shadowColor: palette.shadow,
        backgroundColor: palette.surface,
        indicatorColor: AppColors.primary.withValues(alpha: 0.1),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return textTheme.labelSmall?.copyWith(
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? AppColors.primary : palette.textSecondary,
            height: 1.1,
            letterSpacing: 0,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: AppIconSize.md,
            color: selected ? AppColors.primary : palette.textSecondary,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: textTheme.bodyMedium?.copyWith(color: palette.hint),
        labelStyle: textTheme.bodyMedium,
        prefixIconColor: palette.icon,
        suffixIconColor: palette.iconMuted,
        border: OutlineInputBorder(
          borderRadius: AppRadii.field,
          borderSide: BorderSide(color: palette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadii.field,
          borderSide: BorderSide(color: palette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadii.field,
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadii.field,
          borderSide: const BorderSide(color: AppColors.primary),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          elevation: 0,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(borderRadius: AppRadii.field),
          textStyle: textTheme.titleMedium?.copyWith(color: AppColors.onPrimary),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(borderRadius: AppRadii.field),
          textStyle: textTheme.titleMedium?.copyWith(color: AppColors.onPrimary),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          minimumSize: const Size.fromHeight(48),
          side: const BorderSide(color: AppColors.primary),
          shape: RoundedRectangleBorder(borderRadius: AppRadii.field),
          textStyle: textTheme.titleMedium?.copyWith(color: AppColors.primary),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: textTheme.labelLarge?.copyWith(color: AppColors.primary),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: palette.textPrimary,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: palette.surface,
        selectedColor: AppColors.primary.withValues(alpha: 0.12),
        labelStyle: textTheme.labelLarge,
        secondaryLabelStyle: textTheme.labelLarge,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        side: BorderSide(color: palette.border),
        shape: RoundedRectangleBorder(borderRadius: AppRadii.chip),
      ),
      dividerTheme: DividerThemeData(color: palette.divider, thickness: 1, space: 1),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: brightness == Brightness.dark ? const Color(0xFFE7E5E4) : palette.textPrimary,
        contentTextStyle: textTheme.bodyLarge?.copyWith(
          color: brightness == Brightness.dark ? const Color(0xFF1C1917) : AppColors.onPrimary,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.md)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.surface,
        surfaceTintColor: palette.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyLarge,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: palette.surface,
        surfaceTintColor: palette.surface,
        shape: RoundedRectangleBorder(borderRadius: AppRadii.sheet),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: AppColors.primary),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
      ),
    );
  }
}
