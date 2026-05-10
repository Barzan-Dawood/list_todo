

import 'package:list_todo/db/task_database.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/data_models/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskDataBasesource _basesource;

  TaskRepositoryImpl(this._basesource);

  @override
  Future<void> createTask(TaskModels task) async {
    try {
      await _basesource.addTask(task);
    } catch (e) {
      throw 'e';
    }
  }

  @override
  Future<void> deleteTask(TaskModels task) async {
    try {
      await _basesource.deleteTask(task);
    } catch (e) {
      throw 'e';
    }
  }

  @override
  Future<List<TaskModels>> getAllTask() async {
    try {
      return await _basesource.getAllTasks();
    } catch (e) {
      throw 'e';
    }
  }

  @override
  Future<void> updateTask(TaskModels task) async {
    try {
      await _basesource.updateTask(task);
    } catch (e) {
      throw 'e';
    }
  }

  // Trash-related methods implementation
  @override
  Future<List<TaskModels>> getDeletedTasks() async {
    try {
      return await _basesource.getDeletedTasks();
    } catch (e) {
      throw 'e';
    }
  }

  @override
  Future<void> moveToTrash(TaskModels task) async {
    try {
      await _basesource.moveToTrash(task);
    } catch (e) {
      throw 'e';
    }
  }

  @override
  Future<void> restoreFromTrash(TaskModels task) async {
    try {
      await _basesource.restoreFromTrash(task);
    } catch (e) {
      throw 'e';
    }
  }

  @override
  Future<void> permanentlyDeleteTask(TaskModels task) async {
    try {
      await _basesource.permanentlyDeleteTask(task);
    } catch (e) {
      throw 'e';
    }
  }

  @override
  Future<void> emptyTrash() async {
    try {
      await _basesource.emptyTrash();
    } catch (e) {
      throw 'e';
    }
  }
}
