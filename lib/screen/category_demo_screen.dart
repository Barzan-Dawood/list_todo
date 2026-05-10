import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/widget/select_category.dart';
import 'package:list_todo/widget/category_grid.dart';
import 'package:list_todo/widget/category_dropdown.dart';
import 'package:list_todo/widget/category_buttons.dart';
import 'package:list_todo/widget/category_stats.dart';
import 'package:list_todo/utils/task_categre.dart';


class CategoryDemoScreen extends StatefulWidget {
  const CategoryDemoScreen({super.key});

  @override
  State<CategoryDemoScreen> createState() => _CategoryDemoScreenState();
}

class _CategoryDemoScreenState extends State<CategoryDemoScreen> {
  int selectedViewIndex = 0;
  final List<TaskModels> sampleTasks = [];

  @override
  void initState() {
    super.initState();
    _generateSampleTasks();
  }

  void _generateSampleTasks() {
    final categories = TaskCategory.values;
    for (int i = 0; i < categories.length; i++) {
      final category = categories[i];
      sampleTasks.add(
        TaskModels(
          id: i + 1,
          title: '${"Sample Task".tr} ${i + 1}',
          note: "Sample notes".tr,
          date: '2024-01-15',
          time: '10:00',
          category: category,
          isComplete: false.obs,
          isDeleted: false.obs,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Category Demo".tr),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // شريط التنقل بين الأنواع
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildViewButton(0, "Horizontal".tr, Icons.view_list),
                _buildViewButton(1, "Grid".tr, Icons.grid_view),
                _buildViewButton(2, "Dropdown".tr, Icons.arrow_drop_down),
                _buildViewButton(3, "Buttons".tr, Icons.touch_app),
                _buildViewButton(4, "Stats".tr, Icons.analytics),
              ],
            ),
          ),

          // المحتوى
          Expanded(child: SingleChildScrollView(child: _buildSelectedView())),
        ],
      ),
    );
  }

  Widget _buildViewButton(int index, String title, IconData icon) {
    final isSelected = selectedViewIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedViewIndex = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue[600] : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.blue[600]! : Colors.grey[300]!,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey[600],
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedView() {
    switch (selectedViewIndex) {
      case 0:
        return const SelectCategory();
      case 1:
        return const CategoryGrid();
      case 2:
        return const CategoryDropdown();
      case 3:
        return const CategoryButtons();
      case 4:
        return CategoryStats(
          tasks: sampleTasks,
          isArabic: Get.locale?.languageCode == 'ar',
        );
      default:
        return const SelectCategory();
    }
  }
}
