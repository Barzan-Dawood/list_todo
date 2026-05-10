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
            horizontal: 12,
            vertical: 2,
          ),
          child: Row(
            children: [
              Icon(
                Icons.category,
                color: ThemeColors.getTextSecondaryColor(context),
                size: 14,
              ),
              const SizedBox(width: 5),
              Text(
                "Category".tr,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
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
              horizontal: 12,
              vertical: 3,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: selectedCategory.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(7),
                border: Border.all(
                  color: selectedCategory.color.withOpacity(0.3),
                  width: 0.65,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    selectedCategory.icon,
                    color: selectedCategory.color,
                    size: 14,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      "${"selected_category_label".tr}: ${selectedCategory.getDisplayName(isArabic)}",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 10.5,
                        color: selectedCategory.color,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),

        // قائمة الفئات
        SizedBox(
          height: 54,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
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
