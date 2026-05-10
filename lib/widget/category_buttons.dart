import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:list_todo/controllers/category_controller.dart';
import 'package:list_todo/utils/task_categre.dart';

class CategoryButtons extends GetView<CategoryController> {
  const CategoryButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = TaskCategory.values.toList();
    final isArabic = Get.locale?.languageCode == 'ar';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // عنوان القسم
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(Icons.touch_app, color: Colors.grey[600], size: 20),
              const SizedBox(width: 8),
              Text(
                "Choose Task Category".tr,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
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

        // أزرار الفئات
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: categories.map((category) {
              return Obx(() {
                final isSelected = category == controller.selectedCategory;

                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      controller.updateCategory(category);
                      HapticFeedback.lightImpact();
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        gradient: isSelected
                            ? LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  category.color,
                                  category.color.withOpacity(0.8),
                                ],
                              )
                            : null,
                        color: isSelected ? null : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? category.color
                              : Colors.grey[300]!,
                          width: isSelected ? 2 : 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: isSelected
                                ? category.color.withOpacity(0.3)
                                : Colors.grey.withOpacity(0.1),
                            blurRadius: isSelected ? 12 : 6,
                            offset: Offset(0, isSelected ? 6 : 3),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            category.icon,
                            color: isSelected ? Colors.white : category.color,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            category.getDisplayName(isArabic),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                              color: isSelected
                                  ? Colors.white
                                  : Colors.grey[800],
                            ),
                          ),
                          if (isSelected) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              });
            }).toList(),
          ),
        ),
      ],
    );
  }
}
