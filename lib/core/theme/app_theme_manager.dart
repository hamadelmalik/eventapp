import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:flutter/material.dart';

abstract class AppThemeManager {
  static ThemeData lightTheme = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      centerTitle: true,
      iconTheme: IconThemeData(color: ColorPallet.primaryColor),
      titleTextStyle: TextStyle(
        // fontFamily: FontFamily.inter,
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: ColorPallet.primaryColor,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ColorPallet.primaryColor,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white,
    ),

    scaffoldBackgroundColor: ColorPallet.scaffoldBackgroundColor,
    textTheme: TextTheme(
      headlineSmall: TextStyle(
        //  fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      titleLarge: TextStyle(
        //fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      titleMedium: TextStyle(
        //   fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      bodyLarge: TextStyle(
        //  fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      bodyMedium: TextStyle(
        // fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      bodySmall: TextStyle(
        // fontFamily: FontFamily.inter,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ),
  );
  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: ColorPallet.darkScaffoldBackgroundColor,

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ColorPallet.darkScaffoldBackgroundColor,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: ColorPallet.primaryColor,
    ),
  );
}
