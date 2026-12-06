import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralized color palette. Change a value here and it updates everywhere.
class AppColors {
  static const Color primary = Color.fromARGB(255, 209, 93, 143); // brand pink
  static const Color primaryContainer = Color.fromARGB(255, 255, 236, 242);
  static const Color primaryOutline = Color.fromARGB(255, 240, 207, 217);
  static const Color background = Color.fromARGB(255, 255, 240, 245);
  static const Color surface = Colors.white;
  static const Color onSurface = Colors.black;
  static const Color hint = Color.fromARGB(255, 136, 131, 131);
  static const Color shadow = Color.fromARGB(128, 161, 156, 156);
  static const Color accentPink = Color.fromARGB(255, 227, 93, 138);
  static const Color heartPink = Color.fromARGB(255, 228, 159, 189);
  static const Color tagBackground = Color.fromARGB(255, 250, 189, 215);
}

class AppDimensions {
  // Spacing scale
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;

  // Border radius
  static const double radiusSm = 8.0;
  static const double radiusMd = 16.0;
  static const double radiusLg = 30.0;
  static const double radiusXl = 40.0;
  static const double radiusXxl = 60.0;
  static const double radiusFull = 50.0;

  // Icon sizes
  static const double iconSm = 20.0;
  static const double iconMd = 27.0;
  static const double iconLg = 30.0;

  // Avatar radius used in lists
  static const double avatarRadius = 30.0;

  // Layout constants (absolute positioning — kept as named values so they're not scattered magic numbers)
  static const double calendarBackgroundTop = 50.0;
  static const double calendarBackgroundHeight = 380.0;
  static const double upcomingDatesTop = 450.0;
  static const double fabLeft = 340.0;
  static const double fabTop = 650.0;
  static const double headerContainerHeight = 250.0;
  static const double toggleIndicatorWidth = 110.0;
  static const double dayTagWidth = 70.0;
  static const double dayTagHeight = 30.0;
  static const double daysOfWeekHeight = 80.0;
  static const double toolbarHeight = 70.0;
  static const double navBarHeight = 75.0;
}

class AppTextStyles {
  static TextStyle get appBarTitle => GoogleFonts.dmSans(
        color: AppColors.primary,
        fontWeight: FontWeight.bold,
        fontSize: 30.0,
      );

  static TextStyle get headingLarge => GoogleFonts.dmSans(
        color: AppColors.onSurface,
        fontSize: 30.0,
        fontWeight: FontWeight.bold,
      );

  static TextStyle get headingMedium => GoogleFonts.dmSans(
        color: AppColors.onSurface,
        fontSize: 22.0,
        fontWeight: FontWeight.bold,
      );

  static TextStyle get bodyLarge => GoogleFonts.dmSans(
        color: AppColors.onSurface,
        fontSize: 16.0,
      );

  static TextStyle get labelSmall => GoogleFonts.dmSans(
        color: AppColors.hint,
        fontSize: 12.0,
        fontWeight: FontWeight.bold,
      );
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        surface: AppColors.surface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primaryContainer,
        surfaceTintColor: AppColors.primaryOutline,
        elevation: 0,
        centerTitle: true,
      ),
      textTheme: GoogleFonts.dmSansTextTheme(),
      inputDecorationTheme: InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: GoogleFonts.dmSans(
          color: AppColors.hint,
          fontSize: 20.0,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.accentPink,
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppDimensions.radiusFull)),
        ),
      ),
    );
  }
}
