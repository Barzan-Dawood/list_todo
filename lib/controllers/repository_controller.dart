import 'package:get/get.dart';
import 'package:list_todo/data_models/models/task_repo_impl.dart';
import 'package:list_todo/data_models/task_repository.dart';
import 'package:list_todo/db/task_database.dart';

// GetX controller for providing repository dependencies
class RepositoryController extends GetxController {
  late final TaskRepository taskRepository;

  @override
  void onInit() {
    super.onInit();
    final datasource = TaskDataBasesource();
    taskRepository = TaskRepositoryImpl(datasource);
  }
}
