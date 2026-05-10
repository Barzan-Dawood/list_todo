import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_todo/utils/task_categre.dart';
import 'package:list_todo/data_models/models/model.dart';

class CategoryStats extends StatelessWidget {
  final List<TaskModels> tasks;
  final bool isArabic;

  const CategoryStats({super.key, required this.tasks, required this.isArabic});

  @override
  Widget build(BuildContext context) {
    final categoryStats = _calculateCategoryStats();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(Icons.analytics, color: Colors.grey[600], size: 20),
              const SizedBox(width: 8),
              Text(
                isArabic ? 'إحصائيات الفئات' : 'Category Statistics',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: categoryStats.length,
            itemBuilder: (context, index) {
              final stat = categoryStats[index];
              final percentage = tasks.isEmpty
                  ? 0.0
                  : (stat.count / tasks.length) * 100;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: stat.category.color.withOpacity(0.2),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: stat.category.lightColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        stat.category.icon,
                        color: stat.category.color,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            stat.category.getDisplayName(isArabic),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${stat.count} ${"tasks".tr}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          '${percentage.toStringAsFixed(1)}%',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: stat.category.color,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 60,
                          height: 6,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: percentage / 100,
                            child: Container(
                              decoration: BoxDecoration(
                                color: stat.category.color,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  List<CategoryStat> _calculateCategoryStats() {
    final Map<TaskCategory, int> categoryCounts = {};

    for (final task in tasks) {
      final category = TaskCategory.stringToTaskCategory(task.category.name);
      categoryCounts[category] = (categoryCounts[category] ?? 0) + 1;
    }

    final stats = categoryCounts.entries.map((entry) {
      return CategoryStat(category: entry.key, count: entry.value);
    }).toList();

    stats.sort((a, b) => b.count.compareTo(a.count));
    return stats;
  }
}

class CategoryStat {
  final TaskCategory category;
  final int count;

  CategoryStat({required this.category, required this.count});
}
