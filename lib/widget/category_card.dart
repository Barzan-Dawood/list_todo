import 'package:flutter/material.dart';
import 'package:list_todo/utils/task_categre.dart';
import 'package:list_todo/utils/theme_colors.dart';

class CategoryCard extends StatelessWidget {
  final TaskCategory category;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isArabic;

  const CategoryCard({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 70, // تصغير العرض أكثر
          height: 55, // تصغير الارتفاع أكثر
          margin: const EdgeInsets.only(right: 12),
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
            color: isSelected
                ? null
                : ThemeColors.getCardBackgroundColor(context),
            borderRadius: BorderRadius.circular(15), // تصغير border radius
            border: Border.all(
              color: isSelected
                  ? category.color
                  : ThemeColors.getDividerColor(context),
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
                padding: const EdgeInsets.all(6), // تصغير padding أكثر
                decoration: BoxDecoration(
                  color: isSelected
                      ? category.color.withOpacity(0.15)
                      : category.lightColor,
                  borderRadius: BorderRadius.circular(
                    12,
                  ), // تصغير border radius
                ),
                child: Icon(
                  category.icon,
                  color: isSelected ? category.color : category.darkColor,
                  size: 16, // تصغير حجم الأيقونة أكثر
                ),
              ),
              const SizedBox(height: 4), // تصغير المسافة أكثر
              Text(
                category.getDisplayName(isArabic),
                style: TextStyle(
                  fontSize: 10, // تصغير حجم الخط أكثر
                  fontWeight: isSelected
                      ? FontWeight.w600
                      : FontWeight.w500, // تقليل وزن الخط
                  color: isSelected
                      ? category.color
                      : ThemeColors.getTextPrimaryColor(context),
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (isSelected) ...[
                const SizedBox(height: 2), // تصغير المسافة
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6, // تصغير padding
                    vertical: 1, // تصغير padding
                  ),
                  decoration: BoxDecoration(
                    color: category.color,
                    borderRadius: BorderRadius.circular(
                      8,
                    ), // تصغير border radius
                  ),
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 10,
                  ), // تصغير حجم الأيقونة
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
