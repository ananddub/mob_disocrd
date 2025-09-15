import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Discord-inspired Flutter Theme
/// Based on Discord's official color palette extracted from the Android app
class DiscordTheme {
  // Discord Brand Colors
  static const Color brand = Color(0xFF5865F2);
  static const Color brandLight = Color(0xFF949CF7);
  static const Color brandDark = Color(0xFF4752C4);

  // Discord Status Colors
  static const Color green = Color(0xFF23A55A);
  static const Color greenLight = Color(0xFF3BD67F);
  static const Color greenDark = Color(0xFF1A6334);

  static const Color red = Color(0xFFF23F43);
  static const Color redLight = Color(0xFFFA777B);
  static const Color redDark = Color(0xFFA12829);

  static const Color yellow = Color(0xFFF0B232);
  static const Color yellowLight = Color(0xFFFCC145);
  static const Color yellowDark = Color(0xFF7C4B04);

  // Discord Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Discord Gray Scale
  static const Color gray100 = Color(0xFFF2F2F2);
  static const Color gray200 = Color(0xFFCCCCCC);
  static const Color gray300 = Color(0xFF999999);
  static const Color gray400 = Color(0xFF333333);
  static const Color gray500 = Color(0xFF000000);

  // Discord Background Colors
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color backgroundDark = Color(0xFF212227);
  static const Color backgroundDarker = Color(0xFF1C1D22);

  // Discord Surface Colors
  static const Color surfaceLight = Color(0xFFF2F3F5);
  static const Color surfaceDark = Color(0xFF40444B);

  // Discord Text Colors
  static const Color textPrimary = Color(0xFF060607);
  static const Color textSecondary = Color(0xFF4F5660);
  static const Color textOnBrand = Color(0xFFFFFFFF);

  /// Light Theme (Discord Light Mode)
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: 'GGSans',

    // Color Scheme
    colorScheme: const ColorScheme.light(
      primary: brand,
      onPrimary: white,
      primaryContainer: Color(0xFFE7E9FD),
      onPrimaryContainer: Color(0xFF04050C),

      secondary: green,
      onSecondary: white,
      secondaryContainer: Color(0xFFECFEF1),
      onSecondaryContainer: Color(0xFF031F0C),

      tertiary: yellow,
      onTertiary: black,
      tertiaryContainer: Color(0xFFFFF8EF),
      onTertiaryContainer: Color(0xFF3B2303),

      error: red,
      onError: white,
      errorContainer: Color(0xFFFEF8F9),
      onErrorContainer: Color(0xFF220606),

      surface: backgroundLight,
      onSurface: textPrimary,
      surfaceVariant: surfaceLight,
      onSurfaceVariant: textSecondary,

      outline: gray300,
      outlineVariant: gray200,

      background: backgroundLight,
      onBackground: textPrimary,

      inverseSurface: backgroundDark,
      onInverseSurface: white,
      inversePrimary: brandLight,
    ),

    // App Bar Theme
    appBarTheme: const AppBarTheme(
      backgroundColor: brand,
      foregroundColor: white,
      elevation: 0,
      centerTitle: false,
    ),

    // Card Theme
    cardTheme: CardThemeData(
      color: surfaceLight,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: brand,
        foregroundColor: white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    ),

    // Text Button Theme
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: brand,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
    ),

    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceLight,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: gray300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: gray300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: brand, width: 2),
      ),
    ),

    // Floating Action Button Theme
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: brand,
      foregroundColor: white,
    ),

    // Bottom Navigation Bar Theme
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: backgroundLight,
      selectedItemColor: brand,
      unselectedItemColor: gray300,
      type: BottomNavigationBarType.fixed,
    ),
  );

  /// Dark Theme (Discord Dark Mode)
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'GGSans',

    // Color Scheme
    colorScheme: const ColorScheme.dark(
      primary: brand,
      onPrimary: white,
      primaryContainer: Color(0xFF1E2353),
      onPrimaryContainer: Color(0xFFE7E9FD),

      secondary: green,
      onSecondary: black,
      secondaryContainer: Color(0xFF072F15),
      onSecondaryContainer: Color(0xFFECFEF1),

      tertiary: yellow,
      onTertiary: black,
      tertiaryContainer: Color(0xFF3B2303),
      onTertiaryContainer: Color(0xFFFFF8EF),

      error: red,
      onError: black,
      errorContainer: Color(0xFF501012),
      onErrorContainer: Color(0xFFFEF8F9),

      surface: backgroundDarker,
      onSurface: white,
      surfaceVariant: surfaceDark,
      onSurfaceVariant: Color(0xFFB9BBBE),

      outline: Color(0xFF4F545C),
      outlineVariant: Color(0xFF40444B),

      background: backgroundDarker,
      onBackground: white,

      inverseSurface: backgroundLight,
      onInverseSurface: textPrimary,
      inversePrimary: brand,
    ),

    // App Bar Theme
    appBarTheme: const AppBarTheme(
      backgroundColor: backgroundDark,
      foregroundColor: white,
      elevation: 0,
      centerTitle: false,
    ),

    // Card Theme
    cardTheme: CardThemeData(
      color: surfaceDark,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: brand,
        foregroundColor: white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    ),

    // Text Button Theme
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: brandLight,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
    ),

    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.black,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),

        borderSide: const BorderSide(color: Colors.transparent),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: const BorderSide(color: Colors.transparent),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: const BorderSide(color: Colors.transparent),
      ),
    ),

    // Floating Action Button Theme
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: brand,
      foregroundColor: white,
    ),

    // Bottom Navigation Bar Theme
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: backgroundDark,
      selectedItemColor: brand,
      unselectedItemColor: Color(0xFF72767D),
      type: BottomNavigationBarType.fixed,
    ),
  );
}

/// Discord Color Extensions for easy access
extension DiscordColors on ColorScheme {
  // Status Colors
  Color get online => DiscordTheme.green;
  Color get idle => DiscordTheme.yellow;
  Color get dnd => DiscordTheme.red;
  Color get offline => const Color(0xFF747F8D);

  // Role Colors (commonly used in Discord)
  Color get roleBlue => const Color(0xFF3498DB);
  Color get roleGreen => const Color(0xFF2ECC71);
  Color get rolePurple => const Color(0xFF9B59B6);
  Color get roleOrange => const Color(0xFFE67E22);
  Color get roleRed => const Color(0xFFE74C3C);
  Color get rolePink => const Color(0xFFE91E63);

  // Message Colors
  Color get messageHover => brightness == Brightness.dark
      ? const Color(0xFF32353B)
      : const Color(0xFFF2F3F5);
  Color get messageSelected => brightness == Brightness.dark
      ? const Color(0xFF40444B)
      : const Color(0xFFE3E5E8);
}

/// Usage Example:
///
/// ```dart
/// MaterialApp(
///   theme: DiscordTheme.lightTheme,
///   darkTheme: DiscordTheme.darkTheme,
///   themeMode: ThemeMode.system,
///   home: MyApp(),
/// )
/// ```
