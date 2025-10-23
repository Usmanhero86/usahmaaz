import 'package:flutter/material.dart';

class UElevatedButtonTheme{

  UElevatedButtonTheme._();

  static final lightElevatedButtonTheme = ElevatedButtonThemeData(
style: ElevatedButton.styleFrom(
  elevation: 0,
  backgroundColor: Colors.blue,
  foregroundColor: Colors.white,
  disabledForegroundColor: Colors.grey,
  disabledBackgroundColor: Colors.grey,
  side: BorderSide(color: Colors.blue),
  padding: EdgeInsets.symmetric(vertical: 38),
  textStyle: TextStyle(fontSize: 16, color: Colors.white,
  fontWeight: FontWeight.w600),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
)
  );



  static final darkElevatedButtonTheme = ElevatedButtonThemeData(
style: ElevatedButton.styleFrom(
  elevation: 0,
  backgroundColor: Colors.blue,
  foregroundColor: Colors.white,
  disabledForegroundColor: Colors.grey,
  disabledBackgroundColor: Colors.grey,
  side: BorderSide(color: Colors.blue),
  padding: EdgeInsets.symmetric(vertical: 38),
  textStyle: TextStyle(fontSize: 16, color: Colors.white,
  fontWeight: FontWeight.w600),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
)
  );
}