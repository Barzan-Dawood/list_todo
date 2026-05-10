import 'package:get/get.dart';
import 'package:list_todo/utils/task_categre.dart';

// GetX controller for managing task categories
class CategoryController extends GetxController {
  final Rx<TaskCategory> _selectedCategory =
      TaskCategory.work.obs; // تغيير الفئة الافتراضية إلى البداية

  TaskCategory get selectedCategory => _selectedCategory.value;

  void updateCategory(TaskCategory category) {
    _selectedCategory.value = category;
    update(); // Force UI update
  }

  // Reset to default category
  void resetCategory() {
    _selectedCategory.value = TaskCategory.work;
    update();
  }
}
