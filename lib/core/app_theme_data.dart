import 'package:siajad_mobile/core/color_values.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class AppThemeData {
  static ThemeData getTheme(BuildContext context) {
    const primaryColor = ColorValues.primary50;
    final primaryColorMap = <int, Color>{
      50: primaryColor,
      100: primaryColor,
      200: primaryColor,
      300: primaryColor,
      400: primaryColor,
      500: primaryColor,
      600: primaryColor,
      700: primaryColor,
      800: primaryColor,
      900: primaryColor,
    };
    final primaryMaterialColor =
        MaterialColor(primaryColor.value, primaryColorMap);

    return ThemeData(
      useMaterial3: true,
      primaryColor: primaryColor,
      primarySwatch: primaryMaterialColor,
      colorScheme: ColorScheme.fromSwatch(primarySwatch: primaryMaterialColor),
      scaffoldBackgroundColor: ColorValues.white,
      canvasColor: ColorValues.white,
      brightness: Brightness.light,
      appBarTheme: AppBarTheme(
        toolbarHeight: 48,
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        elevation: 0,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: ColorValues.primary70,
        unselectedItemColor: ColorValues.base90,
        selectedIconTheme: IconThemeData(
          size: 6.w,
          color: ColorValues.primary70,
        ),
        selectedLabelStyle: GoogleFonts.poppins(
          color: ColorValues.primary70,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: GoogleFonts.poppins(
          color: ColorValues.base70,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
      iconTheme: IconThemeData(size: 6.w, color: ColorValues.base100),
      navigationBarTheme: NavigationBarThemeData(
        elevation: 0,
        indicatorColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        surfaceTintColor: ColorValues.white,
        backgroundColor: ColorValues.white,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: ColorValues.primary50,
              fontSize: 13,
              height: 0,
              fontWeight: FontWeight.bold,
            );
          }
          return const TextStyle(
            color: ColorValues.base70,
            fontSize: 13,
            height: 0,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: ColorValues.primary50);
          }
          return const IconThemeData(color: ColorValues.base70);
        }),
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 32,
          fontWeight: FontWeight.w800,
        ),
        displayMedium: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 28,
          fontWeight: FontWeight.w700,
        ),
        displaySmall: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 24,
          fontWeight: FontWeight.w700,
        ),
        headlineLarge: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
        headlineSmall: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        titleLarge: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
        titleSmall: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
        bodyLarge: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.4,
        ),
        bodySmall: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.4,
        ),
        labelLarge: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        labelSmall: GoogleFonts.poppins(
          color: ColorValues.text50,
          fontSize: 10,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
