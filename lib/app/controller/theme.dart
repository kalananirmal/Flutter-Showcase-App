import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_showcase/utils/utils.dart';

/// A service provider class for managing the theme of the application.
/// This class provides methods to toggle the theme between light and dark,
/// and retrieve the current theme data and mode.
///
/// **Important**: Don't make colors public
/// Always access through [Theme] using [BuildContext]
///
/// Example Usage:
///
/// ```dart
/// color: Theme.of(context).colorScheme.primary
/// ```

class ThemeServiceProvider with ChangeNotifier {
  ThemeServiceProvider();

  ThemeData get lightTheme => _lightThemeData();
  ThemeMode get themeMode => ThemeMode.light;

  final Color _primaryColor = const Color(0xFFEAEBF4);
  final Color _onPrimaryColor = const Color(0xFF0B0D0E);
  final Color _secondaryColor = const Color(0xFF59BE54);
  final Color _onSecondaryColor = const Color(0xFFFFFFFF);

  ThemeData _lightThemeData() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: _primaryColor,
        primary: _primaryColor,
        onPrimary: _onPrimaryColor,
        secondary: _secondaryColor,
        onSecondary: _onSecondaryColor,
      ),
      scaffoldBackgroundColor: _primaryColor,
      fontFamily: _fontFamily(),
      bottomNavigationBarTheme: _bottomNavigationBarTheme(),
      textButtonTheme: _textButtonThemeData(),
      elevatedButtonTheme: _elevatedButtonThemeData(),
      appBarTheme: _appBarTheme(),
      cardTheme: _cardTheme(),
    );
  }

  String? _fontFamily() {
    return _textTheme().fontFamily;
  }

  TextStyle _textTheme() {
    return GoogleFonts.inter();
  }

  BottomNavigationBarThemeData _bottomNavigationBarTheme() {
    return BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: _secondaryColor,
      showSelectedLabels: false,
      selectedIconTheme: IconThemeData(
        color: _onPrimaryColor,
        size: 28,
      ),
      unselectedIconTheme: IconThemeData(
        color: _onPrimaryColor.withOpacity(0.38),
        size: 26,
      ),
      unselectedLabelStyle: _textTheme().copyWith(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: _onPrimaryColor,
      ),
      elevation: 0,
    );
  }

  TextButtonThemeData _textButtonThemeData() {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: _onPrimaryColor,
        elevation: 0,
        textStyle: _textTheme().copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 4),
        alignment: Alignment.centerLeft,
      ),
    );
  }

  ElevatedButtonThemeData _elevatedButtonThemeData() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _secondaryColor,
        foregroundColor: _onPrimaryColor,
        textStyle: _textTheme().copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minimumSize: const Size(219, 48),
      ),
    );
  }

  AppBarTheme _appBarTheme() {
    return AppBarTheme(
      foregroundColor: _onPrimaryColor,
      backgroundColor: _secondaryColor,
      elevation: 0,
      centerTitle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(16.0),
        ),
      ),
      titleTextStyle: _textTheme().copyWith(
        fontSize: 16,
        color: _onPrimaryColor,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  CardThemeData _cardTheme() {
    return CardThemeData(
      elevation: 0,
      color: _onSecondaryColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.0),
      ),
    );
  }

  static void setSystemUIOverlayStyle({bool isDark = false}) {
    if (isDark) {
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: Colors.black,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
      );
    } else {
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          systemNavigationBarColor: Colors.white,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
      );
    }
  }
}
