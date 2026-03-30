import 'package:flutter/material.dart';

import '../../constants/colors.dart';

class SwitchButtonTheme {
  SwitchButtonTheme._();

  static const lightSwitchTheme = SwitchThemeData(
    trackOutlineColor: WidgetStatePropertyAll(HkColors.primary),
    trackColor: WidgetStatePropertyAll(HkColors.primary),
    thumbColor: WidgetStatePropertyAll(HkColors.white),
  );

  static const darkSwitchTheme = SwitchThemeData(
    trackOutlineColor: WidgetStatePropertyAll(HkColors.dark),
    trackColor: WidgetStatePropertyAll(HkColors.dark),
    thumbColor: WidgetStatePropertyAll(HkColors.white),
  );
}
