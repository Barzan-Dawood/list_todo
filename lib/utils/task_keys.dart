import 'package:flutter/material.dart';

@immutable
class TaskKeys {
  const TaskKeys._();

  static const String id = 'id';
  static const String title = 'title';
  static const String note = 'note';
  static const String time = 'time';
  static const String date = 'date';
  static const String category = 'category';
  static const String isComplete = 'isComplete';
  static const String isDeleted = 'isDeleted'; // مفتاح حالة الحذف
  static const String reminderType = 'reminderType'; // مفتاح نوع التذكير
  static const String hasReminder = 'hasReminder'; // مفتاح وجود التذكير
}
