import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_todo/main.dart';

class ThemeController extends GetxController {
  // متغير تفاعلي لتتبع حالة الوضع المظلم
  final _isDarkMode = false.obs;

  // Getter للوصول لحالة الوضع المظلم
  bool get isDarkMode => _isDarkMode.value;

  // Getter للحصول على الثيم الحالي
  ThemeData get currentTheme => _isDarkMode.value ? _darkTheme : _lightTheme;

  @override
  void onInit() {
    super.onInit();
    _loadThemePreference();
  }

  // تحميل تفضيل الوضع المظلم من SharedPreferences
  void _loadThemePreference() {
    final isDark = sharedPreferences?.getBool('isDarkMode') ?? false;
    _isDarkMode.value = isDark;
    _applyTheme();
  }

  // حفظ تفضيل الوضع المظلم
  void _saveThemePreference() {
    sharedPreferences?.setBool('isDarkMode', _isDarkMode.value);
  }

  // تبديل الوضع المظلم
  void toggleTheme() {
    _isDarkMode.value = !_isDarkMode.value;
    _saveThemePreference();
    _applyTheme();
  }

  // تطبيق الثيم
  void _applyTheme() {
    Get.changeTheme(currentTheme);
  }

  // الثيم الفاتح — تركواز هادئ مع أسطح دافئة
  static final ThemeData _lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF0D9488),
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: const Color(0xFFF4FAFA),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF0F766E),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 1,
      shadowColor: Colors.black.withOpacity(0.06),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0D9488),
        foregroundColor: Colors.white,
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFF0D9488),
      foregroundColor: Colors.white,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF0FDFA),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFCCFBF1)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFCCFBF1)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color(0xFF0D9488),
          width: 2,
        ),
      ),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: Color(0xFF134E4A),
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: Color(0xFF134E4A),
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        color: Color(0xFF134E4A),
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: Color(0xFF134E4A),
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: TextStyle(color: Color(0xFF3F4F4D)),
      bodyMedium: TextStyle(color: Color(0xFF3F4F4D)),
      bodySmall: TextStyle(color: Color(0xFF64748B)),
    ),
    iconTheme: const IconThemeData(color: Color(0xFF0F766E)),
    dividerTheme: const DividerThemeData(
      color: Color(0xFFCCFBF1),
      thickness: 1,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 8,
    ),
  );

  // الثيم المظلم — أسطح عميقة بلمسة تركواز
  static final ThemeData _darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF14B8A6),
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF0C1616),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF134E4A),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFF152A2A),
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.35),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF14B8A6),
        foregroundColor: const Color(0xFF042F2E),
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFF14B8A6),
      foregroundColor: Color(0xFF042F2E),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1A3333),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF285C5A)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF285C5A)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color(0xFF2DD4BF),
          width: 2,
        ),
      ),
      labelStyle: const TextStyle(color: Color(0xFFCBD5E1)),
      hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: Color(0xFFECFEFF),
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: Color(0xFFECFEFF),
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        color: Color(0xFFECFEFF),
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: Color(0xFFECFEFF),
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: TextStyle(color: Color(0xFFCFDEDE)),
      bodyMedium: TextStyle(color: Color(0xFFCFDEDE)),
      bodySmall: TextStyle(color: Color(0xFF94A3A8)),
    ),
    iconTheme: const IconThemeData(color: Color(0xFF5EEAD4)),
    dividerTheme: const DividerThemeData(
      color: Color(0xFF285C5A),
      thickness: 1,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Color(0xFF152A2A),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: const Color(0xFF152A2A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 8,
    ),
  );
}
