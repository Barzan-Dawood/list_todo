import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/controllers/task_controller.dart';
import 'package:list_todo/utils/app_alerts.dart';

class SimpleDeleteDialog extends StatelessWidget {
  final TaskController taskController;
  final TaskModels task;

  const SimpleDeleteDialog({
    super.key,
    required this.taskController,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: Row(
        children: [
          const Icon(Icons.delete, color: Colors.red, size: 24),
          const SizedBox(width: 10),
          Text(
            'Delete Task'.tr,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
      content: Text(
        'delete_task_confirm_named'.trParams({'title': task.title}),
        style: const TextStyle(fontSize: 16),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel'.tr, style: TextStyle(color: Colors.grey[600])),
        ),
        ElevatedButton(
          onPressed: () => _deleteTask(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text('Delete'.tr),
        ),
      ],
    );
  }

  Future<void> _deleteTask(BuildContext context) async {
    Get.back(); // إغلاق الحوار

    try {
      await taskController.deleteTask(task);
      AppAlerts.displaySnackbar(
        context,
        "Task deleted successfully".tr,
        isSuccess: true,
      );
    } catch (error) {
      AppAlerts.displaySnackbar(
        context,
        "Failed to delete task".tr,
        isError: true,
      );
    }
  }
}
