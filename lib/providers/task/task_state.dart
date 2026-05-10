import 'package:equatable/equatable.dart';
import 'package:list_todo/data_models/models/model.dart';

// State class for managing task list state with Equatable for value comparison
class TaskState extends Equatable {
  final List<TaskModels> tasks;

  const TaskState(this.tasks);
  const TaskState.initial({this.tasks = const []});

  // Create a new state with updated tasks list
  TaskState copyWith({List<TaskModels>? tasks}) {
    return TaskState(tasks ?? this.tasks);
  }

  @override
  List<Object> get props => [tasks];
}
