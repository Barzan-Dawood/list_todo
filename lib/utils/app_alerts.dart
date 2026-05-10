import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/controllers/task_controller.dart';
import 'package:list_todo/widget/quick_delete_sheet.dart';

class AppAlerts {
  AppAlerts._();

  static displaySnackbar(
    BuildContext context,
    String msg, {
    bool isSuccess = false,
    bool isError = false,
  }) {
    // Determine colors based on type
    Color backgroundColor;
    Color textColor;
    IconData icon;

    if (isSuccess) {
      backgroundColor = Colors.green[600]!;
      textColor = Colors.white;
      icon = Icons.check_circle;
    } else if (isError) {
      backgroundColor = Colors.red[600]!;
      textColor = Colors.white;
      icon = Icons.error;
    } else {
      backgroundColor = Colors.black87;
      textColor = Colors.white;
      icon = Icons.info;
    }

    // Use Get.snackbar instead of ScaffoldMessenger to avoid context issues
    Get.snackbar(
      '', // Empty title
      msg,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: backgroundColor,
      colorText: textColor,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(10),
      borderRadius: 10,
      icon: Icon(icon, color: textColor, size: 20),
      shouldIconPulse: true,
      barBlur: 10,
      overlayBlur: 0.5,
    );
  }

  static Future<void> showDeleteAlertDialog(
    BuildContext context,
    TaskController taskController,
    TaskModels task,
  ) async {
    // استخدام QuickDeleteSheet كتصميم افتراضي
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return QuickDeleteSheet(taskController: taskController, task: task);
      },
    );
  }

  static Future<void> showQuickDeleteSheet(
    BuildContext context,
    TaskController taskController,
    TaskModels task,
  ) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return QuickDeleteSheet(taskController: taskController, task: task);
      },
    );
  }
}
