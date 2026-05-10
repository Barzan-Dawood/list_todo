import 'package:flutter/material.dart';

enum TaskCategory {
  work(Icons.work, Color(0xFF3B82F6), 'العمل', 'Work'),
  personal(Icons.person, Color(0xFFEC4899), 'شخصية', 'Personal'),
  shopping(Icons.shopping_bag, Color(0xFF10B981), 'التسوق', 'Shopping'),
  health(Icons.favorite, Color(0xFFEF4444), 'الصحة', 'Health'),
  education(Icons.school, Color(0xFF0EA5E9), 'التعليم', 'Education'),
  home(Icons.home, Color(0xFFF59E0B), 'المنزل', 'Home'),
  travel(Icons.flight, Color(0xFF0891B2), 'السفر', 'Travel'),
  social(Icons.people, Color(0xFFF43F5E), 'اجتماعي', 'Social'),
  finance(Icons.account_balance_wallet, Color(0xFF059669), 'مالي', 'Finance'),
  entertainment(Icons.movie, Color(0xFFDC2626), 'ترفيه', 'Entertainment');

  static TaskCategory stringToTaskCategory(String name) {
    try {
      return TaskCategory.values.firstWhere(
        (category) => category.name == name,
      );
    } catch (e) {
      return TaskCategory.work; // تغيير الفئة الافتراضية إلى البداية
    }
  }

  final IconData icon;
  final Color color;
  final String arabicName;
  final String englishName;

  const TaskCategory(this.icon, this.color, this.arabicName, this.englishName);

  // الحصول على الاسم حسب اللغة
  String getDisplayName(bool isArabic) {
    return isArabic ? arabicName : englishName;
  }

  // الحصول على لون فاتح للخلفية
  Color get lightColor {
    return color.withOpacity(0.1);
  }

  // الحصول على لون متوسط للحدود
  Color get mediumColor {
    return color.withOpacity(0.3);
  }

  // الحصول على لون غامق للنص
  Color get darkColor {
    return color.withOpacity(0.8);
  }
}
