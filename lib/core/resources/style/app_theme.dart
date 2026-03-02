import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_text_style.dart';

class AppTheme {
  AppTheme._();

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: GoogleFonts.inter().fontFamily,
    scaffoldBackgroundColor: AppColors.darkBlue,
    // ------------------------ APP BAR ------------------------ //
    appBarTheme: const AppBarThemeData(
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.darkBlue,
      foregroundColor: AppColors.gold,
    ),
    // -------------------------- BOTTOM SHEET -------------------------- //
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.darkBlue,
    ),
    // -------------------------- LIST TILE -------------------------- //
    listTileTheme: const ListTileThemeData(
      titleTextStyle: AppTextStyle.titleMedium,
      iconColor: AppColors.gold,
    ),
    // -------------------------- FAB -------------------------- //
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.gold,
      foregroundColor: AppColors.darkBlue,
    ),
    // ------------------------- ICON BUTTON ------------------------- //
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        iconColor: WidgetStateProperty.all(AppColors.darkBlue),
      ),
    ),
    // ------------------------- ICON ------------------------- //
    iconTheme: const IconThemeData(color: AppColors.darkBlue),
    // ------------------------- ELEVATED BUTTON ------------------------- //
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(AppColors.gold),
        foregroundColor: WidgetStateProperty.all(AppColors.darkBlue),
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(vertical: 18),
        ),
        textStyle: const WidgetStatePropertyAll(TextStyle(fontSize: 20)),
      ),
    ),
    // ------------------------ INPUT DECORATION ------------------------ //
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(16),
      hintStyle: AppTextStyle.hint,
      errorStyle: AppTextStyle.error,
      focusColor:
          const WidgetStateColor.fromMap(<WidgetStatesConstraint, Color>{
            WidgetState.error: AppColors.red,
            WidgetState.focused: AppColors.gold,
            WidgetState.any: AppColors.white,
          }),
      hoverColor:
          const WidgetStateColor.fromMap(<WidgetStatesConstraint, Color>{
            WidgetState.error: AppColors.red,
            WidgetState.focused: AppColors.gold,
            WidgetState.any: AppColors.white,
          }),
      suffixIconColor:
          const WidgetStateColor.fromMap(<WidgetStatesConstraint, Color>{
            WidgetState.error: AppColors.red,
            WidgetState.focused: AppColors.gold,
            WidgetState.any: AppColors.lightBlue,
          }),
      // floatingLabelStyle: const TextStyle(
      //   color: WidgetStateColor.fromMap(<WidgetStatesConstraint, Color>{
      //     WidgetState.error: AppColors.red,
      //     WidgetState.focused: AppColors.blue,
      //     WidgetState.any: AppColors.gray,
      //   }),
      // ),
      outlineBorder: const BorderSide(
        color: WidgetStateColor.fromMap(<WidgetStatesConstraint, Color>{
          WidgetState.error: AppColors.red,
          WidgetState.focused: AppColors.gold,
          WidgetState.any: AppColors.lightBlue,
        }),
        width: 2,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.lightBlue, width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.gold, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.red, width: 2),
      ),
      disabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: AppColors.gold),
      ),
    ),
    // ------------------------ TEXT STYLE ------------------------ //
    textTheme: const TextTheme(
      titleLarge: AppTextStyle.titleLarge,
      titleMedium: AppTextStyle.titleMedium,
      titleSmall: AppTextStyle.titleSmall,
      bodySmall: AppTextStyle.bodySmall,
    ),
  );
}
