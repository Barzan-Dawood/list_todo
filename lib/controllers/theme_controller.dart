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

  // الثيم الفاتح
  static final ThemeData _lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF7C3AED), // بنفسجي عصري
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: const Color(0xFFF8FAFC), // خلفية رمادية فاتحة
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF7C3AED), // بنفسجي عصري
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF7C3AED), // بنفسجي عصري
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFF7C3AED), // بنفسجي عصري
      foregroundColor: Colors.white,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF8FAFC), // خلفية رمادية فاتحة
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)), // رمادي فاتح
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)), // رمادي فاتح
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: Color(0xFF7C3AED),
          width: 2,
        ), // بنفسجي عصري
      ),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: Color(0xFF1E293B), // رمادي غامق
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: Color(0xFF1E293B), // رمادي غامق
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        color: Color(0xFF1E293B), // رمادي غامق
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: Color(0xFF1E293B), // رمادي غامق
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: TextStyle(color: Color(0xFF475569)), // رمادي متوسط
      bodyMedium: TextStyle(color: Color(0xFF475569)), // رمادي متوسط
      bodySmall: TextStyle(color: Color(0xFF64748B)), // رمادي فاتح
    ),
    iconTheme: const IconThemeData(color: Color(0xFF7C3AED)), // بنفسجي عصري
    dividerTheme: const DividerThemeData(
      color: Color(0xFFE2E8F0), // رمادي فاتح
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

  // الثيم المظلم
  static final ThemeData _darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF8B5CF6), // بنفسجي عصري
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF0F172A), // أزرق غامق جداً
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E293B), // أزرق غامق
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFF1E293B), // أزرق غامق
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF8B5CF6), // بنفسجي عصري
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFF8B5CF6), // بنفسجي عصري
      foregroundColor: Colors.white,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF334155), // رمادي غامق
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF475569)), // رمادي متوسط
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF475569)), // رمادي متوسط
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: Color(0xFF8B5CF6),
          width: 2,
        ), // بنفسجي عصري
      ),
      labelStyle: const TextStyle(color: Color(0xFFCBD5E1)), // رمادي فاتح
      hintStyle: const TextStyle(color: Color(0xFF94A3B8)), // رمادي متوسط
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: Color(0xFFF8FAFC), // أبيض فاتح
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: Color(0xFFF8FAFC), // أبيض فاتح
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        color: Color(0xFFF8FAFC), // أبيض فاتح
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: Color(0xFFF8FAFC), // أبيض فاتح
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: TextStyle(color: Color(0xFFCBD5E1)), // رمادي فاتح
      bodyMedium: TextStyle(color: Color(0xFFCBD5E1)), // رمادي فاتح
      bodySmall: TextStyle(color: Color(0xFF94A3B8)), // رمادي متوسط
    ),
    iconTheme: const IconThemeData(color: Color(0xFF8B5CF6)), // بنفسجي عصري
    dividerTheme: const DividerThemeData(
      color: Color(0xFF334155), // رمادي غامق
      thickness: 1,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Color(0xFF1E293B), // أزرق غامق
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: const Color(0xFF1E293B), // أزرق غامق
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 8,
    ),
  );
}
