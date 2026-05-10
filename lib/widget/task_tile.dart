import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/utils/theme_colors.dart';
import 'package:list_todo/widget/helper.dart';
import 'package:list_todo/language/lang_controller.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task, this.onCompleted});
  final TaskModels task;
  final Function(bool?)? onCompleted;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final double iconOpacity = task.isComplete.value ? 0.3 : 0.5;
      final backgroundOpacity = task.isComplete.value ? 0.1 : 0.3;
      final textDecoration = task.isComplete.value
          ? TextDecoration.lineThrough
          : TextDecoration.none;
      final fontWeight = task.isComplete.value
          ? FontWeight.normal
          : FontWeight.bold;

      return Container(
        margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
        decoration: BoxDecoration(
          color: ThemeColors.getCardBackgroundColor(context).withOpacity(0.8),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: ThemeColors.getPrimaryColor(context).withOpacity(0.1),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: ThemeColors.getShadowColor(context),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: task.category.color.withOpacity(backgroundOpacity),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: task.category.color.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                padding: const EdgeInsets.all(6),
                child: Icon(
                  task.category.icon,
                  color: task.category.color.withOpacity(iconOpacity),
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: fontWeight,
                        color: ThemeColors.getTextPrimaryColor(context),
                      ).copyWith(decoration: textDecoration),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    GetBuilder<MyLangController>(
                      builder: (langController) => Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 12,
                            color: ThemeColors.getTextSecondaryColor(context),
                          ),
                          const SizedBox(width: 3),
                          Text(
                            _formatTimeForDisplay(task.time),
                            style: TextStyle(
                              fontSize: 12,
                              color: ThemeColors.getTextSecondaryColor(context),
                            ).copyWith(decoration: textDecoration),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Wrap checkbox in GestureDetector to prevent InkWell interference
              GestureDetector(
                onTap: () {
                  if (onCompleted != null) {
                    onCompleted!(!task.isComplete.value);
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: task.isComplete.value
                        ? ThemeColors.getSuccessColor(context).withOpacity(0.1)
                        : ThemeColors.getPrimaryColor(context).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: task.isComplete.value
                          ? ThemeColors.getSuccessColor(
                              context,
                            ).withOpacity(0.3)
                          : ThemeColors.getPrimaryColor(
                              context,
                            ).withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  padding: const EdgeInsets.all(3),
                  child: Checkbox(
                    value: task.isComplete.value,
                    onChanged: onCompleted,
                    activeColor: ThemeColors.getSuccessColor(context),
                    checkColor: Colors.white,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                    side: BorderSide(
                      color: task.isComplete.value
                          ? ThemeColors.getSuccessColor(
                              context,
                            ).withOpacity(0.5)
                          : ThemeColors.getPrimaryColor(
                              context,
                            ).withOpacity(0.5),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  // إعادة تنسيق الوقت حسب اللغة الحالية
  String _formatTimeForDisplay(String timeString) {
    try {
      // محاولة تحليل الوقت من النص المحفوظ
      final time = _parseTimeString(timeString);
      // إعادة تنسيق الوقت حسب اللغة الحالية
      return Helpers.timeToString(time);
    } catch (e) {
      // إذا فشل التحليل، إرجاع النص الأصلي
      return timeString;
    }
  }

  // تحليل النص إلى TimeOfDay
  TimeOfDay _parseTimeString(String timeString) {
    try {
      // محاولة تحليل الوقت باستخدام التنسيق الحالي
      final time = Helpers.getTimeFormat().parse(timeString);
      return TimeOfDay(hour: time.hour, minute: time.minute);
    } catch (e) {
      // إذا فشل، محاولة تحليل بتنسيق 24 ساعة
      try {
        final parts = timeString.split(':');
        if (parts.length == 2) {
          final hour = int.parse(parts[0]);
          final minute = int.parse(parts[1]);
          return TimeOfDay(hour: hour, minute: minute);
        }
      } catch (e2) {
        // إذا فشل كل شيء، إرجاع الوقت الحالي
      }
      return TimeOfDay.now();
    }
  }
}
