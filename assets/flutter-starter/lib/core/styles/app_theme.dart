import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starter_app/core/styles/app_palette.dart';

final class AppTheme {
  AppTheme._();

  static ThemeData light() {
    return ThemeData(
      useMaterial3: false,
      scaffoldBackgroundColor: AppPalette.background,
      colorScheme: const ColorScheme.light(
        primary: AppPalette.primary,
        secondary: AppPalette.secondary,
        surface: AppPalette.surface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppPalette.textPrimary,
        elevation: 0,
      ),
      scrollbarTheme: ScrollbarThemeData(
        radius: Radius.circular(10.r),
        thumbColor: const WidgetStatePropertyAll(AppPalette.primary),
        thickness: WidgetStatePropertyAll(6.w),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppPalette.primary
              : Colors.transparent;
        }),
        checkColor: const WidgetStatePropertyAll(AppPalette.textInverse),
        side: const BorderSide(color: AppPalette.textPrimary),
      ),
    );
  }
}
