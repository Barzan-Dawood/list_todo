
import 'package:list_todo/data_models/models/model.dart';

abstract class TaskRepository {
  Future<void> createTask(TaskModels task);
  Future<void> updateTask(TaskModels task);
  Future<void> deleteTask(TaskModels task);
  Future<List<TaskModels>> getAllTask();

  // Trash-related methods
  Future<List<TaskModels>> getDeletedTasks();
  Future<void> moveToTrash(TaskModels task);
  Future<void> restoreFromTrash(TaskModels task);
  Future<void> permanentlyDeleteTask(TaskModels task);
  Future<void> emptyTrash();
}
