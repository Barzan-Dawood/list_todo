import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:list_todo/controllers/category_controller.dart';
import 'package:list_todo/utils/task_categre.dart';
import 'package:list_todo/utils/theme_colors.dart';
import 'package:list_todo/widget/category_card.dart';

class SelectCategory extends GetView<CategoryController> {
  const SelectCategory({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = TaskCategory.values.toList();
    final isArabic = Get.locale?.languageCode == 'ar';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // عنوان القسم
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ), // تصغير padding
          child: Row(
            children: [
              Icon(
                Icons.category,
                color: ThemeColors.getTextSecondaryColor(context),
                size: 16,
              ), // تصغير حجم الأيقونة
              const SizedBox(width: 6), // تصغير المسافة
              Text(
                "Category".tr,
                style: TextStyle(
                  fontWeight: FontWeight.w500, // تقليل وزن الخط
                  fontSize: 14, // تصغير حجم الخط
                  color: ThemeColors.getTextPrimaryColor(context),
                ),
              ),
            ],
          ),
        ),

        // عرض الفئة المختارة حالياً
        Obx(() {
          final selectedCategory = controller.selectedCategory;
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 4,
            ), // تصغير padding
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 6,
              ), // تصغير padding
              decoration: BoxDecoration(
                color: selectedCategory.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8), // تصغير border radius
                border: Border.all(
                  color: selectedCategory.color.withOpacity(0.3),
                  width: 0.8, // تصغير عرض الحدود
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    selectedCategory.icon,
                    color: selectedCategory.color,
                    size: 16, // تصغير حجم الأيقونة
                  ),
                  const SizedBox(width: 6), // تصغير المسافة
                  Text(
                    "${isArabic ? 'الفئة المختارة' : 'Selected Category'}: ${selectedCategory.getDisplayName(isArabic)}",
                    style: TextStyle(
                      fontWeight: FontWeight.w500, // تقليل وزن الخط
                      fontSize: 12, // تصغير حجم الخط
                      color: selectedCategory.color,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),

        // قائمة الفئات
        SizedBox(
          height: 65, // تصغير ارتفاع القائمة أكثر
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];

              return Obx(() {
                final isSelected = category == controller.selectedCategory;

                return CategoryCard(
                  category: category,
                  isSelected: isSelected,
                  isArabic: isArabic,
                  onTap: () {
                    controller.updateCategory(category);
                    // إضافة تأثير صوتي أو اهتزازي (اختياري)
                    HapticFeedback.lightImpact();
                  },
                );
              });
            },
          ),
        ),
      ],
    );
  }
}
