import 'package:flutter/material.dart';
import '../constants/colors.dart';
import 'custom_themes/appbar_theme.dart';
import 'custom_themes/bottom_sheet_theme.dart';
import 'custom_themes/checkbox_theme.dart';
import 'custom_themes/colors_theme.dart';
import 'custom_themes/chip_theme.dart';
import 'custom_themes/elevated_button_theme.dart';
import 'custom_themes/outlined_button_theme.dart';
import 'custom_themes/text_field_theme.dart';
import 'custom_themes/text_selection_theme.dart';
import 'custom_themes/text_theme.dart';

class DAppTheme {
  DAppTheme._();

  /// App font (same as the Figma design). Cairo is still registered in
  /// pubspec.yaml if we need to go back.
  static const String fontFamily = 'IBMPlexSansArabic';

  static ThemeData lightTheme(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      // iconTheme: ,
      brightness: Brightness.light,
      primaryColor: ColorRes.black,

      /// App green as the default color, so default widgets (loading
      /// circles, switches, focused fields, dialog buttons) are not purple
      colorScheme: const ColorScheme.light(
        primary: ColorRes.primary,
        onPrimary: ColorRes.white,
        secondary: ColorRes.primary,
        onSecondary: ColorRes.white,
        surface: ColorRes.white,
        onSurface: ColorRes.textNavy,
      ),
      progressIndicatorTheme:
          const ProgressIndicatorThemeData(color: ColorRes.primary),
      scaffoldBackgroundColor: ColorRes.grey6,
      textTheme: DTextTheme.lightTextTheme,
      chipTheme: DChipTheme.lightChipTheme,
      textSelectionTheme: DTextSelectionTheme.lightTextSelection,
      // cardTheme: DCardTheme.lightCardTheme,
      appBarTheme: DAppBarTheme.lightAppBarTheme,
      checkboxTheme: DCheckBoxTheme.lightCheckboxTheme,
      bottomSheetTheme: DBottomSheetTheme.lightBottomSheetTheme,
      elevatedButtonTheme: DElevatedButtonTheme.lightElevatedButtonTheme,
      outlinedButtonTheme: DOutlinedButtonTheme.lightOutlinedButtonTheme,
      inputDecorationTheme: DTextFormFieldTheme.lightInputDecorationTheme,
      extensions: [DColorsTheme.light],
    );
  }

  static ThemeData darkTheme(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      // cardTheme: DCardTheme.darkCardTheme,
      brightness: Brightness.dark,
      primaryColor: ColorRes.darkPrimary,
      colorScheme: const ColorScheme.dark(
        primary: ColorRes.darkPrimary,
        surface: ColorRes.darkBackground,
        onSurface: ColorRes.darkTextPrimary,
      ),
      progressIndicatorTheme:
          const ProgressIndicatorThemeData(color: ColorRes.darkPrimary),
      textTheme: DTextTheme.darkTextTheme,
      scaffoldBackgroundColor: ColorRes.darkBackground,
      dividerColor: ColorRes.darkBorder,
      appBarTheme: DAppBarTheme.darkAppBarTheme,
      textSelectionTheme: DTextSelectionTheme.darkTextSelection,
      checkboxTheme: DCheckBoxTheme.darkCheckboxTheme,
      bottomSheetTheme: DBottomSheetTheme.darkBottomSheetTheme,
      elevatedButtonTheme: DElevatedButtonTheme.darkElevatedButtonTheme,
      outlinedButtonTheme: DOutlinedButtonTheme.darkOutlinedButtonTheme,
      inputDecorationTheme: DTextFormFieldTheme.darkInputDecorationTheme,
      extensions: const [DColorsTheme.dark],
    );
  }

  static Widget datePickerBuilder(BuildContext context, Widget? child) {
    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: ColorScheme.light(
          primary: ColorRes.primary,
          onPrimary: ColorRes.white,
          surface: ColorRes.white,
          onSurface: ColorRes.black,
        ),
        textTheme: TextTheme(
          titleLarge: TextStyle(
            color: ColorRes.black,
            fontWeight: FontWeight.bold,
            fontSize: 6,
          ),
        ),
        dialogTheme: DialogTheme(
          backgroundColor: ColorRes.white,
          titleTextStyle: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(
                color: ColorRes.black,
                fontWeight: FontWeight.bold,
                fontSize: 6,
              ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: ColorRes.primary,
          ),
        ),
      ),
      child: child!,
    );
  }
}
