import 'package:autilyze/utils/theme/widgets_theme/appbar_theme.dart';
import 'package:autilyze/utils/theme/widgets_theme/bottom_sheet_theme.dart';
import 'package:autilyze/utils/theme/widgets_theme/checkbox_theme.dart';
import 'package:autilyze/utils/theme/widgets_theme/chip_theme.dart';
import 'package:autilyze/utils/theme/widgets_theme/elevated_button_theme.dart';
import 'package:autilyze/utils/theme/widgets_theme/outlined_button_theme.dart';
import 'package:autilyze/utils/theme/widgets_theme/text_field_theme.dart';
import 'package:autilyze/utils/theme/widgets_theme/text_theme.dart';
import 'package:flutter/material.dart';

import '../constants/colors.dart';

class HkAppTheme {
  HkAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: false,
    primarySwatch: HkColors.materialColor,
    fontFamily: 'Poppins',
    disabledColor: HkColors.grey,
    brightness: Brightness.light,
    primaryColor: HkColors.primary,
    textTheme: HkTextTheme.lightTextTheme,
    chipTheme: HkChipTheme.lightChipTheme,
    scaffoldBackgroundColor: HkColors.white,
    appBarTheme: HkAppBarTheme.lightAppBarTheme,
    //switchTheme: SwitchButtonTheme.lightSwitchTheme,
    checkboxTheme: HkCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: HkBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: HkElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: HkOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: HkTextFormFieldTheme.lightInputDecorationTheme,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: false,
    primarySwatch: HkColors.materialColor,
    fontFamily: 'Poppins',
    disabledColor: HkColors.grey,
    brightness: Brightness.dark,
    primaryColor: HkColors.primary,
    textTheme: HkTextTheme.darkTextTheme,
    chipTheme: HkChipTheme.darkChipTheme,
    scaffoldBackgroundColor: HkColors.black,
    appBarTheme: HkAppBarTheme.darkAppBarTheme,
    //switchTheme: SwitchButtonTheme.darkSwitchTheme,
    checkboxTheme: HkCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: HkBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: HkElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: HkOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: HkTextFormFieldTheme.darkInputDecorationTheme,
  );
}
