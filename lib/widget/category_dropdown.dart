import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_todo/controllers/category_controller.dart';
import 'package:list_todo/utils/task_categre.dart';

class CategoryDropdown extends GetView<CategoryController> {
  const CategoryDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = TaskCategory.values.toList();
    final isArabic = Get.locale?.languageCode == 'ar';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // عنوان القسم
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Icon(Icons.category, color: Colors.grey[600], size: 20),
              const SizedBox(width: 8),
              Text(
                "Task Category".tr,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
        ),

        // عرض الفئة المختارة حالياً
        Obx(() {
          final selectedCategory = controller.selectedCategory;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: selectedCategory.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: selectedCategory.color.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    selectedCategory.icon,
                    color: selectedCategory.color,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "${isArabic ? 'الفئة المختارة' : 'Selected Category'}: ${selectedCategory.getDisplayName(isArabic)}",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: selectedCategory.color,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),

        // القائمة المنسدلة
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Obx(() {
              final selectedCategory = controller.selectedCategory;
              return DropdownButtonHideUnderline(
                child: DropdownButton<TaskCategory>(
                  value: selectedCategory,
                  isExpanded: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  icon: Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.grey[600],
                  ),
                  items: categories.map((category) {
                    return DropdownMenuItem<TaskCategory>(
                      value: category,
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: category.lightColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              category.icon,
                              color: category.color,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              category.getDisplayName(isArabic),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey[800],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (TaskCategory? newValue) {
                    if (newValue != null) {
                      controller.updateCategory(newValue);
                    }
                  },
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
