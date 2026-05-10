import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/data_models/task_repository.dart';
import 'package:list_todo/controllers/reminder_controller.dart';
import 'package:list_todo/widget/helper.dart';

// GetX controller for managing tasks with performance optimizations
class TaskController extends GetxController {
  final TaskRepository _repository;
  final RxList<TaskModels> _tasks = <TaskModels>[].obs;
  final RxList<TaskModels> _completedTasks = <TaskModels>[].obs;
  final RxList<TaskModels> _incompletedTasks = <TaskModels>[].obs;
  final RxList<TaskModels> _deletedTasks = <TaskModels>[].obs; // Trash tasks
  // Cache for date filtering to avoid repeated computations
  DateTime? _lastFilterDate;
  final RxBool _isLoading = false.obs;

  TaskController(this._repository);

  @override
  void onInit() {
    super.onInit();
    // Defer initial task loading to avoid build-time rebuilds
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Check if controller is still available before calling getTasks
      if (Get.isRegistered<TaskController>()) {
        getTasks();
      }
    });
  }

  List<TaskModels> get tasks => _tasks;
  List<TaskModels> get completedTasks => _completedTasks;
  List<TaskModels> get incompletedTasks => _incompletedTasks;
  List<TaskModels> get deletedTasks => _deletedTasks; // Trash tasks
  bool get isLoading => _isLoading.value;

  // Reactive method to filter tasks when date changes
  void onDateChanged(DateTime selectedDate) {
    // Only filter if date has actually changed
    if (_lastFilterDate == null ||
        _lastFilterDate!.year != selectedDate.year ||
        _lastFilterDate!.month != selectedDate.month ||
        _lastFilterDate!.day != selectedDate.day) {
      filterTasksByDate(selectedDate);
    } else {
      // Force UI update even if date hasn't changed
      if (Get.isRegistered<TaskController>()) {
        update();
      }
    }
  }

  // Optimized task filtering with caching
  void filterTasksByDate(DateTime selectedDate) {
    _lastFilterDate = selectedDate;
    // Use compute for heavy filtering operations
    _filterTasksInBackground(selectedDate);
  }

  // Force refresh filtered lists (used after adding new tasks)
  void refreshFilteredLists() {
    if (_lastFilterDate != null) {
      _filterTasksInBackground(_lastFilterDate!);
    } else {
      // If no filter date, update all lists
      _completedTasks.assignAll(_tasks.where((task) => task.isComplete.value));
      _incompletedTasks.assignAll(
        _tasks.where((task) => !task.isComplete.value),
      );
    }

    // Force UI update
    if (Get.isRegistered<TaskController>()) {
      update();
    }
  }

  void _filterTasksInBackground(DateTime selectedDate) {
    final completed = <TaskModels>[];
    final incompleted = <TaskModels>[];

    for (var task in _tasks) {
      if (_isTaskFromSelectedDate(task, selectedDate)) {
        if (task.isComplete.value) {
          completed.add(task);
        } else {
          incompleted.add(task);
        }
      }
    }

    _completedTasks.assignAll(completed);
    _incompletedTasks.assignAll(incompleted);

    // Force UI update
    if (Get.isRegistered<TaskController>()) {
      update();
    }
  }

  // Optimized date comparison without string parsing
  bool _isTaskFromSelectedDate(TaskModels task, DateTime selectedDate) {
    try {
      // Parse date once and cache if needed
      final taskDate = _parseTaskDate(task.date);
      return taskDate.year == selectedDate.year &&
          taskDate.month == selectedDate.month &&
          taskDate.day == selectedDate.day;
    } catch (e) {
      return false;
    }
  }

  // Cached date parsing
  DateTime? _cachedTaskDate;
  String? _cachedTaskDateString;

  DateTime _parseTaskDate(String dateString) {
    if (_cachedTaskDateString == dateString && _cachedTaskDate != null) {
      return _cachedTaskDate!;
    }

    final parsed = Helpers.tryParseTaskDate(dateString);
    final result = parsed ?? DateTime.now();
    _cachedTaskDate = result;
    _cachedTaskDateString = dateString;
    return result;
  }

  Future<void> createTask(TaskModels task) async {
    try {
      _isLoading.value = true;

      // Create task in database
      await _repository.createTask(task);

      // Add task to local list immediately for better UX
      _tasks.add(task);

      // Refresh filtered lists immediately
      refreshFilteredLists();

      // Refresh tasks from database to ensure consistency
      await getTasks();
    } catch (e) {
      debugPrint('Error creating task: $e');
      rethrow; // Re-throw to handle in UI
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> deleteTask(TaskModels task) async {
    try {
      _isLoading.value = true;

      // Move task to trash instead of permanent deletion
      await _repository.moveToTrash(task);

      // Remove task from local lists immediately for better UX
      _tasks.removeWhere((t) => t.id == task.id);
      _completedTasks.removeWhere((t) => t.id == task.id);
      _incompletedTasks.removeWhere((t) => t.id == task.id);

      // Force UI update
      if (Get.isRegistered<TaskController>()) {
        update();
      }

      // Refresh tasks from database to ensure consistency
      await getTasks();
    } catch (e) {
      debugPrint('Error moving task to trash: $e');
      rethrow; // Re-throw to handle in UI
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> updateTask(TaskModels task) async {
    try {
      _isLoading.value = true;

      final isCompleted = !task.isComplete.value;
      final updatedTask = task.copyWith(isComplete: isCompleted);

      // Update task in local lists immediately for better UX
      final taskIndex = _tasks.indexWhere((t) => t.id == task.id);
      if (taskIndex != -1) {
        _tasks[taskIndex] = updatedTask;
      }

      // Force UI update immediately
      if (Get.isRegistered<TaskController>()) {
        update();
      }

      // Update filtered lists immediately
      refreshFilteredLists();

      // Update task in database
      await _repository.updateTask(updatedTask);

      // Force UI update
      if (Get.isRegistered<TaskController>()) {
        update();
      }
    } catch (e) {
      debugPrint('Error updating task: $e');
      rethrow; // Re-throw to handle in UI
    } finally {
      _isLoading.value = false;
    }
  }

  // تحديث بيانات المهمة بالكامل (للتحرير)
  Future<void> updateTaskData(TaskModels updatedTask) async {
    try {
      _isLoading.value = true;

      // Update task in local lists immediately for better UX
      final taskIndex = _tasks.indexWhere((t) => t.id == updatedTask.id);
      if (taskIndex != -1) {
        _tasks[taskIndex] = updatedTask;
      }

      // Force UI update immediately
      if (Get.isRegistered<TaskController>()) {
        update();
      }

      // Update filtered lists immediately
      refreshFilteredLists();

      // Update task in database
      await _repository.updateTask(updatedTask);

      // تحديث التذكيرات
      if (Get.isRegistered<ReminderController>()) {
        final reminderController = Get.find<ReminderController>();
        if (updatedTask.hasReminder) {
          await reminderController.scheduleTaskReminder(updatedTask);
        } else {
          await reminderController.cancelTaskReminder(updatedTask);
        }
      }

      // Force UI update
      if (Get.isRegistered<TaskController>()) {
        update();
      }
    } catch (e) {
      debugPrint('Error updating task data: $e');
      rethrow; // Re-throw to handle in UI
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> getTasks() async {
    try {
      _isLoading.value = true;

      // Get tasks from database
      final tasks = await _repository.getAllTask();

      // Store current filter date before clearing cache
      final currentFilterDate = _lastFilterDate;

      // Update state safely
      _tasks.assignAll(tasks);
      // Clear cache when tasks change
      _lastFilterDate = null;

      // Update filtered lists if we had a current filter date
      if (currentFilterDate != null) {
        filterTasksByDate(currentFilterDate);
      } else {
        // If no filter date, update all lists
        _completedTasks.assignAll(
          _tasks.where((task) => task.isComplete.value),
        );
        _incompletedTasks.assignAll(
          _tasks.where((task) => !task.isComplete.value),
        );
      }

      // Force UI update only when necessary
      if (Get.isRegistered<TaskController>()) {
        update();
      }
    } catch (e) {
      debugPrint('Error getting tasks: $e');
      rethrow; // Re-throw to handle in UI
    } finally {
      _isLoading.value = false;
    }
  }

  // Trash-related methods
  Future<void> getDeletedTasks() async {
    try {
      _isLoading.value = true;
      final tasks = await _repository.getDeletedTasks();
      _deletedTasks.assignAll(tasks);

      if (Get.isRegistered<TaskController>()) {
        update();
      }
    } catch (e) {
      debugPrint('Error getting deleted tasks: $e');
      rethrow;
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> restoreFromTrash(TaskModels task) async {
    try {
      _isLoading.value = true;

      // Restore task from trash
      await _repository.restoreFromTrash(task);

      // Remove from deleted tasks list
      _deletedTasks.removeWhere((t) => t.id == task.id);

      // Refresh main tasks list
      await getTasks();

      if (Get.isRegistered<TaskController>()) {
        update();
      }
    } catch (e) {
      debugPrint('Error restoring task: $e');
      rethrow;
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> permanentlyDeleteTask(TaskModels task) async {
    try {
      _isLoading.value = true;

      // Permanently delete task
      await _repository.permanentlyDeleteTask(task);

      // Remove from deleted tasks list
      _deletedTasks.removeWhere((t) => t.id == task.id);

      if (Get.isRegistered<TaskController>()) {
        update();
      }
    } catch (e) {
      debugPrint('Error permanently deleting task: $e');
      rethrow;
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> emptyTrash() async {
    try {
      _isLoading.value = true;

      // Empty all trash
      await _repository.emptyTrash();

      // Clear deleted tasks list
      _deletedTasks.clear();

      if (Get.isRegistered<TaskController>()) {
        update();
      }
    } catch (e) {
      debugPrint('Error emptying trash: $e');
      rethrow;
    } finally {
      _isLoading.value = false;
    }
  }
}
