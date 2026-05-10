import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/controllers/category_controller.dart';
import 'package:list_todo/controllers/date_controller.dart';
import 'package:list_todo/controllers/time_controller.dart';
import 'package:list_todo/controllers/task_controller.dart';
import 'package:list_todo/utils/app_alerts.dart';
import 'package:list_todo/widget/helper.dart';
import 'package:list_todo/widget/my_text_filed.dart';
import 'package:list_todo/widget/mytxt.dart';
import 'package:list_todo/widget/select_category.dart';
import 'package:list_todo/widget/select_date_time.dart';
import 'package:list_todo/widget/select_reminder.dart';
import 'package:list_todo/utils/theme_colors.dart';
import 'package:list_todo/controllers/reminder_controller.dart';


class AddTaskScreen extends StatefulWidget {
  static AddTaskScreen builder(BuildContext context, GoRouterState state) =>
      const AddTaskScreen();

  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController _title = TextEditingController();
  final TextEditingController _note = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _title.dispose();
    _note.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.getBackgroundColor(context),
      appBar: AppBar(
        backgroundColor: ThemeColors.getPrimaryColor(context),
        centerTitle: true,
        title: MyTxt(
          text: "Add New Task".tr,
          color: Colors.white,
          fontWeight: FontWeight.bold,
          size: 22,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SelectCategory(),
              const SizedBox(height: 10),
              const SelectDateTime(),
              const SizedBox(height: 10),
              const SelectReminder(),
              const SizedBox(height: 10),
              MyTextFiled(
                title: 'Task Title'.tr,
                hintText: "Title".tr,
                controller: _title,
                maxlines: null,
              ),
              const SizedBox(height: 10),
              MyTextFiled(
                title: 'Title Note'.tr,
                hintText: "Note".tr,
                controller: _note,
                maxlines: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 90, left: 90, top: 25),
                child: ElevatedButton.icon(
                  onPressed: _addTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ThemeColors.getPrimaryColor(context),
                  ),
                  icon: const Icon(Icons.save, color: Colors.white),
                  label: Text(
                    "Save".tr,
                    style: const TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addTask() async {
    final title = _title.text.trim();
    final note = _note.text.trim();
    final dateController = Get.find<DateController>();
    final timeController = Get.find<TimeController>();
    final categoryController = Get.find<CategoryController>();
    final taskController = Get.find<TaskController>();
    final reminderController = Get.find<ReminderController>();

    final date = dateController.selectedDate;
    final time = timeController.selectedTime;
    final category = categoryController.selectedCategory;

    if (title.isNotEmpty) {
      final task = TaskModels(
        title: title,
        note: note,
        time: Helpers.timeToString(time),
        date: Helpers.formatDate(date),
        category: category,
        isComplete: false.obs,
        isDeleted: false.obs,
        hasReminder: reminderController.hasReminder.value,
        reminderType: reminderController.selectedReminderType.value,
      );

      await taskController.createTask(task).then((value) async {
        // جدولة التذكير إذا كان مفعلاً
        if (reminderController.hasReminder.value) {
          await reminderController.scheduleTaskReminder(task);
        }

        AppAlerts.displaySnackbar(context, "Task Add Successfully".tr);
        Get.offAllNamed("/home");
      });
    } else {
      AppAlerts.displaySnackbar(context, "Task Title cannot be empty".tr);
    }
  }
}
