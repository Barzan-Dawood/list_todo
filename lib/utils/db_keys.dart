import 'package:flutter/material.dart';
import 'package:list_todo/utils/task_keys.dart';

@immutable
class DBKeys {
  const DBKeys._();

  static const String dbName = 'task.db';
  static const String dbTable = 'tasks';
  static const String idColumn = TaskKeys.id;
  static const String titleColumn = TaskKeys.title;
  static const String noteColumn = TaskKeys.note;
  static const String timeColumn = TaskKeys.time;
  static const String dateColumn = TaskKeys.date;
  static const String categoryColumn = TaskKeys.category;
  static const String isCompleteColumn = TaskKeys.isComplete;
}
