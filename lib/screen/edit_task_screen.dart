import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/controllers/category_controller.dart';
import 'package:list_todo/controllers/date_controller.dart';
import 'package:list_todo/controllers/time_controller.dart';
import 'package:list_todo/controllers/task_controller.dart';
import 'package:list_todo/utils/app_alerts.dart';
import 'package:list_todo/utils/theme_colors.dart';
import 'package:list_todo/widget/helper.dart';
import 'package:list_todo/widget/my_text_filed.dart';
import 'package:list_todo/widget/select_category.dart';
import 'package:list_todo/widget/select_date_time.dart';
import 'package:list_todo/widget/select_reminder.dart';
import 'package:list_todo/controllers/reminder_controller.dart';
import 'package:list_todo/utils/reminder_type.dart';

class EditTaskScreen extends StatefulWidget {
  final TaskModels task; // المهمة المراد تعديلها

  const EditTaskScreen({super.key, required this.task});

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final TextEditingController _title = TextEditingController();
  final TextEditingController _note = TextEditingController();
  late DateController _dateController;
  late TimeController _timeController;
  late CategoryController _categoryController;
  late TaskController _taskController;
  late ReminderController _reminderController;

  @override
  void initState() {
    super.initState();
    // تهيئة المتحكمات
    _dateController = Get.find<DateController>();
    _timeController = Get.find<TimeController>();
    _categoryController = Get.find<CategoryController>();
    _taskController = Get.find<TaskController>();
    _reminderController = Get.find<ReminderController>();

    // تعبئة البيانات الحالية للمهمة
    _loadTaskData();
  }

  // تحميل بيانات المهمة الحالية
  void _loadTaskData() {
    _title.text = widget.task.title;
    _note.text = widget.task.note;

    // تحويل التاريخ من النص إلى DateTime (نفس منطق الحفظ/التنبيهات)
    final parsedDate = Helpers.tryParseTaskDate(widget.task.date);
    _dateController.updateDate(parsedDate ?? DateTime.now());

    // تحويل الوقت من النص إلى TimeOfDay
    final parsedTime =
        Helpers.tryParseTaskTime(widget.task.time) ?? TimeOfDay.now();
    _timeController.updateTime(parsedTime);

    // تعيين الفئة
    _categoryController.updateCategory(widget.task.category);

    // تعيين التذكيرات
    _reminderController.updateReminderStatus(widget.task.hasReminder);
    _reminderController.updateReminderType(widget.task.reminderType);
    if (widget.task.hasReminder &&
        (widget.task.reminderType == ReminderType.none ||
            widget.task.reminderType == ReminderType.oneDay)) {
      _reminderController.updateReminderType(ReminderType.onTime);
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.getBackgroundColor(context),
      appBar: _buildAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeaderSection(),
              const SizedBox(height: 20),
              const SelectCategory(),
              const SizedBox(height: 15),
              const SelectDateTime(),
              const SizedBox(height: 15),
              const SelectReminder(),
              const SizedBox(height: 15),
              MyTextFiled(
                title: 'Task Title'.tr,
                hintText: "Enter task title".tr,
                controller: _title,
                maxlines: null,
              ),
              const SizedBox(height: 15),
              MyTextFiled(
                title: 'Task notes'.tr,
                hintText: "Enter task notes (optional)".tr,
                controller: _note,
                maxlines: 5,
              ),
              const SizedBox(height: 30),
              _buildActionButtons(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // تصميم شريط التطبيق
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: ThemeColors.getPrimaryColor(context),
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: ThemeColors.getCardBackgroundColor(context),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: ThemeColors.getShadowColor(context),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: widget.task.category.color,
            size: 20,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      title: Text(
        "Edit Task".tr,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      centerTitle: true,
    );
  }

  // قسم الرأس
  Widget _buildHeaderSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            widget.task.category.color.withOpacity(0.1),
            widget.task.category.color.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: widget.task.category.color.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: ThemeColors.getCardBackgroundColor(context),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: widget.task.category.color.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Icon(
              widget.task.category.icon,
              size: 30,
              color: widget.task.category.color,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Edit Task".tr,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: widget.task.category.color,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "Edit task details".tr,
                  style: TextStyle(
                    fontSize: 14,
                    color: ThemeColors.getTextSecondaryColor(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // أزرار الإجراءات
  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            icon: Icons.save,
            title: "Save Changes".tr,
            color: Colors.green,
            onPressed: _updateTask,
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: _buildActionButton(
            icon: Icons.cancel,
            title: "Cancel".tr,
            color: Colors.grey,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ],
    );
  }

  // زر إجراء واحد
  Widget _buildActionButton({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color, color.withOpacity(0.8)]),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // تحديث المهمة
  void _updateTask() async {
    final title = _title.text.trim();
    final note = _note.text.trim();
    final date = _dateController.selectedDate;
    final time = _timeController.selectedTime;
    final category = _categoryController.selectedCategory;

    if (title.isEmpty) {
      AppAlerts.displaySnackbar(context, "Task Title cannot be empty".tr);
      return;
    }

    if (widget.task.id == null) {
      AppAlerts.displaySnackbar(
        context,
        "Error updating task".tr,
        isError: true,
      );
      return;
    }

    try {
      // إنشاء مهمة محدثة مع الحفاظ على المعرف والحالة
      final updatedTask = TaskModels(
        id: widget.task.id, // الحفاظ على المعرف الأصلي
        title: title,
        note: note,
        time: Helpers.timeToString(time),
        date: Helpers.formatDate(date),
        category: category,
        isComplete: widget.task.isComplete, // الحفاظ على حالة الإكمال
        isDeleted: widget.task.isDeleted, // الحفاظ على حالة الحذف
        hasReminder: _reminderController.hasReminder.value,
        reminderType: _reminderController.selectedReminderType.value,
      );

      // جدولة/إلغاء التذكير تتم داخل updateTaskData — لا تكرر هنا (يقلل الأعطال والتعارض)
      await _taskController.updateTaskData(updatedTask);

      if (!mounted) return;

      AppAlerts.displaySnackbar(
        context,
        "Task updated successfully".tr,
        isSuccess: true,
      );

      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      AppAlerts.displaySnackbar(
        context,
        "Error updating task".tr,
        isError: true,
      );
    }
  }
}
