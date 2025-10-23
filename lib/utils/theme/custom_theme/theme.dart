import 'package:flutter/material.dart';

import 'custom_theme/app_bar_theme.dart';
import 'custom_theme/bottom_sheet_theme.dart';
import 'custom_theme/checkbox_theme.dart';
import 'custom_theme/chip_theme.dart';
import 'custom_theme/elevated_button_theme.dart';
import 'custom_theme/outlined_button_theme.dart';
import 'custom_theme/text_form_field_theme.dart';
import 'custom_theme/text_theme.dart';


class UAppTheme{
UAppTheme._();

static ThemeData lightTheme =ThemeData(
  useMaterial3: true,
  fontFamily: 'Poppins',
  brightness: Brightness.light,
  primaryColor: Colors.blue,
  scaffoldBackgroundColor: Colors.white,
  textTheme: UTextTheme.lightTextTheme,
  chipTheme: UChipTheme.lightChipTheme,
  appBarTheme: UAppBarTheme.lightAppBarTheme,
  checkboxTheme: UCheckBoxTheme.lightCheckboxTheme,
  bottomSheetTheme: UBottomSheetTheme.lightBottomSheetData,
  elevatedButtonTheme: UElevatedButtonTheme.lightElevatedButtonTheme,
  outlinedButtonTheme: UOutlinedButtonTheme.lightOutlinedButtonTheme,
  inputDecorationTheme: UTextFormFieldTheme.lightInputDecorationTheme
 
);
static ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  fontFamily: 'Poppins',
  brightness: Brightness.dark,
  primaryColor: Colors.blue,
  scaffoldBackgroundColor: Colors.black,
  textTheme: UTextTheme.darkTextTheme,
  chipTheme: UChipTheme.darkChipTheme,
  appBarTheme: UAppBarTheme.darktAppBarTheme,
  checkboxTheme: UCheckBoxTheme.darkCheckboxTheme,
  bottomSheetTheme: UBottomSheetTheme.darkBottomSheetData,
  elevatedButtonTheme: UElevatedButtonTheme.darkElevatedButtonTheme,
  outlinedButtonTheme: UOutlinedButtonTheme.darkOutlinedButtonTheme,
  inputDecorationTheme: UTextFormFieldTheme.darkInputDecorationTheme
);

}