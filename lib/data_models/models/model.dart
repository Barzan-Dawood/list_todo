import 'package:equatable/equatable.dart';
import 'package:get/get.dart';
import 'package:list_todo/utils/reminder_type.dart';
import 'package:list_todo/utils/task_categre.dart';
import 'package:list_todo/utils/task_keys.dart';


class TaskModels extends Equatable {
  final int? id;
  final String title;
  final String note;
  final String time;
  final String date;
  final TaskCategory category;
  final RxBool isComplete;
  final RxBool isDeleted; // حالة الحذف الجديدة
  final ReminderType reminderType; // نوع التذكير
  final bool hasReminder; // هل يوجد تذكير

  const TaskModels({
    this.id,
    required this.title,
    required this.note,
    required this.time,
    required this.date,
    required this.category,
    required this.isComplete,
    required this.isDeleted,
    this.reminderType = ReminderType.none,
    this.hasReminder = false,
  });

  @override
  List<Object> get props {
    return [
      id ?? 0, // Use 0 as default for null id to avoid null safety issues
      title,
      note,
      time,
      date,
      category, // Add category to props for proper equality comparison
      isComplete,
      isDeleted,
      reminderType,
      hasReminder,
    ];
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      TaskKeys.id: id,
      TaskKeys.title: title,
      TaskKeys.note: note,
      TaskKeys.time: time,
      TaskKeys.date: date,
      TaskKeys.category: category.name,
      TaskKeys.isComplete: isComplete.value ? 1 : 0,
      TaskKeys.isDeleted: isDeleted.value ? 1 : 0, // حفظ حالة الحذف
      TaskKeys.reminderType: reminderType.name,
      TaskKeys.hasReminder: hasReminder ? 1 : 0,
    };
  }

  factory TaskModels.fromJson(Map<String, dynamic> map) {
    return TaskModels(
      id: map[TaskKeys.id],
      title: map[TaskKeys.title],
      note: map[TaskKeys.note],
      time: map[TaskKeys.time],
      date: map[TaskKeys.date],
      category: TaskCategory.stringToTaskCategory(map[TaskKeys.category]),
      isComplete: (map[TaskKeys.isComplete] == 1 ? true : false).obs,
      isDeleted: (map[TaskKeys.isDeleted] == 1 ? true : false)
          .obs, // قراءة حالة الحذف أو افتراضياً false للملفات القديمة
      reminderType: _parseReminderType(map[TaskKeys.reminderType]),
      hasReminder: map[TaskKeys.hasReminder] == 1,
    );
  }

  static ReminderType _parseReminderType(String? reminderTypeString) {
    if (reminderTypeString == null) return ReminderType.none;
    try {
      return ReminderType.values.firstWhere(
        (type) => type.name == reminderTypeString,
        orElse: () => ReminderType.none,
      );
    } catch (e) {
      return ReminderType.none;
    }
  }

  TaskModels copyWith({
    int? id,
    String? title,
    String? note,
    String? time,
    String? date,
    TaskCategory? category,
    bool? isComplete,
    bool? isDeleted,
    ReminderType? reminderType,
    bool? hasReminder,
  }) {
    return TaskModels(
      id: id ?? this.id,
      title: title ?? this.title,
      note: note ?? this.note,
      time: time ?? this.time,
      date: date ?? this.date,
      category: category ?? this.category,
      isComplete: isComplete != null ? isComplete.obs : this.isComplete,
      isDeleted: isDeleted != null ? isDeleted.obs : this.isDeleted,
      reminderType: reminderType ?? this.reminderType,
      hasReminder: hasReminder ?? this.hasReminder,
    );
  }
}
