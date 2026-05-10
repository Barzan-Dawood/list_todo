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
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 58,
          height: 50,
          margin: const EdgeInsets.only(right: 8),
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
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? category.color
                  : ThemeColors.getDividerColor(context),
              width: isSelected ? 2 : 1.1,
            ),
            boxShadow: [
              BoxShadow(
                color: isSelected
                    ? category.color.withOpacity(0.22)
                    : Colors.grey.withOpacity(0.08),
                blurRadius: isSelected ? 7 : 4,
                offset: Offset(0, isSelected ? 3 : 2),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: isSelected
                      ? category.color.withOpacity(0.15)
                      : category.lightColor,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(
                  category.icon,
                  color: isSelected ? category.color : category.darkColor,
                  size: 14,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                category.getDisplayName(isArabic),
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: isSelected
                      ? FontWeight.w600
                      : FontWeight.w500,
                  color: isSelected
                      ? category.color
                      : ThemeColors.getTextPrimaryColor(context),
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (isSelected) ...[
                const SizedBox(height: 1),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 0,
                  ),
                  decoration: BoxDecoration(
                    color: category.color,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 8,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
