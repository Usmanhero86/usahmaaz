import 'package:flutter/material.dart';

class UChipTheme {
  UChipTheme._();
  // light
  static ChipThemeData lightChipTheme = ChipThemeData(
    disabledColor: Colors.grey.withValues(alpha: 0.4),
    labelStyle: TextStyle(color: Colors.black),
    selectedColor: Colors.blue,
    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    checkmarkColor: Colors.white,
  );

  //dark

  static ChipThemeData darkChipTheme = ChipThemeData(
    disabledColor: Colors.grey.withValues(alpha: 0.4),
    labelStyle: TextStyle(color: Colors.black),
    selectedColor: Colors.blue,
    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    checkmarkColor: Colors.white,
  );
}
