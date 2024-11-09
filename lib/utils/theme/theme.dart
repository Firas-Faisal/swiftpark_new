import 'package:flutter/material.dart';
import 'package:swiftpark_new/utils/theme/custom_themes/appbar_theme.dart';
import 'package:swiftpark_new/utils/theme/custom_themes/botto_sheet_theme.dart';
import 'package:swiftpark_new/utils/theme/custom_themes/checkbox_theme.dart';
import 'package:swiftpark_new/utils/theme/custom_themes/chip_theme.dart';
import 'package:swiftpark_new/utils/theme/custom_themes/elevated_button_theme.dart';
import 'package:swiftpark_new/utils/theme/custom_themes/outline_button_theme.dart';
import 'package:swiftpark_new/utils/theme/custom_themes/text_field_theme.dart';
import 'package:swiftpark_new/utils/theme/custom_themes/text_theme.dart';

class TAppTheme {
  TAppTheme._();

  static ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
      brightness: Brightness.light,
      primaryColor: Colors.transparent,
      textTheme: TTextTheme.lightTextTheme,
      chipTheme: TChipTheme.lightChipTheme,
      scaffoldBackgroundColor: const Color(0xFFF0DFC8),
      appBarTheme: TAppBarTheme.lightAppBarTheme,
      checkboxTheme: TCheckboxTheme.lightCheckboxTheme,
      bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
      elevatedButtonTheme: TElevatedButtonTheme.lightElevatedButtonTheme,
      outlinedButtonTheme: TOutLinedButtonTheme.lightOutLinedButtonTheme,
      inputDecorationTheme: TTextFormFieldTheme.lightInputDecrationTheme);
  static ThemeData darkTheme = ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
      brightness: Brightness.light,
      primaryColor: Colors.blue,
      textTheme: TTextTheme.lightTextTheme,
      chipTheme: TChipTheme.lightChipTheme,
      scaffoldBackgroundColor: const Color(0xFFF0DFC8),
      appBarTheme: TAppBarTheme.lightAppBarTheme,
      checkboxTheme: TCheckboxTheme.lightCheckboxTheme,
      bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
      elevatedButtonTheme: TElevatedButtonTheme.lightElevatedButtonTheme,
      outlinedButtonTheme: TOutLinedButtonTheme.lightOutLinedButtonTheme,
      inputDecorationTheme: TTextFormFieldTheme.lightInputDecrationTheme);
}
