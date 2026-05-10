import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:list_todo/controllers/category_controller.dart';
import 'package:list_todo/utils/task_categre.dart';

class CategoryGrid extends GetView<CategoryController> {
  const CategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = TaskCategory.values.toList();
    final isArabic = Get.locale?.languageCode == 'ar';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(Icons.grid_view, color: Colors.grey[600], size: 20),
              const SizedBox(width: 8),
              Text(
                isArabic ? 'اختر الفئة' : 'Select Category',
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

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.1,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];

              return Obx(() {
                final isSelected = category == controller.selectedCategory;

                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      controller.updateCategory(category);
                      HapticFeedback.lightImpact();
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      decoration: BoxDecoration(
                        gradient: isSelected
                            ? LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  category.color.withOpacity(0.2),
                                  category.color.withOpacity(0.1),
                                ],
                              )
                            : null,
                        color: isSelected ? null : Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? category.color
                              : Theme.of(context).dividerColor,
                          width: isSelected ? 2.5 : 1.5,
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
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? category.color.withOpacity(0.15)
                                  : category.lightColor,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              category.icon,
                              color: isSelected
                                  ? category.color
                                  : category.darkColor,
                              size: 28,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            category.getDisplayName(isArabic),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                              color: isSelected
                                  ? category.color
                                  : Colors.grey[800],
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (isSelected) ...[
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: category.color,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 12,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              });
            },
          ),
        ),
      ],
    );
  }
}
