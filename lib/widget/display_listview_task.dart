import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/controllers/task_controller.dart';
import 'package:list_todo/utils/app_alerts.dart';
import 'package:list_todo/widget/task_detils.dart';
import 'package:list_todo/widget/task_tile.dart';
import 'package:list_todo/utils/theme_colors.dart';  

class ListViewTask extends StatelessWidget {
  const ListViewTask(this.color, {super.key, this.isCompleteTasks = false});

  final bool isCompleteTasks;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final taskController = Get.find<TaskController>();

    return Obx(() {
      final height = isCompleteTasks
          ? MediaQuery.sizeOf(context).height * 0.25
          : MediaQuery.sizeOf(context).height * 0.3;

      final currentTasks = isCompleteTasks
          ? taskController.completedTasks
          : taskController.incompletedTasks;

      return Container(
        height: height,
        decoration: BoxDecoration(
          gradient: ThemeColors.getTaskGradient(context, isCompleteTasks),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isCompleteTasks
                ? ThemeColors.getSuccessColor(context).withOpacity(0.3)
                : ThemeColors.getPrimaryColor(context).withOpacity(0.3),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: isCompleteTasks
                  ? ThemeColors.getSuccessColor(context).withOpacity(0.15)
                  : ThemeColors.getPrimaryColor(context).withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 6),
              spreadRadius: 2,
            ),
            BoxShadow(
              color: ThemeColors.getShadowColor(context),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.white.withOpacity(0.1), Colors.transparent],
              ),
            ),
            child: currentTasks.isEmpty
                ? _buildEmptyState(context, isCompleteTasks)
                : _buildTaskList(context, taskController, currentTasks),
          ),
        ),
      );
    });
  }

  // Extracted task item builder for better performance
  Widget _buildTaskItem(
    BuildContext context,
    TaskController taskController,
    TaskModels task,
    List<TaskModels> currentTasks,
  ) {
    return Column(
      children: [
        InkWell(
          onLongPress: () async {
            AppAlerts.showDeleteAlertDialog(context, taskController, task);
          },
          onTap: () async {
            // Show details in modal bottom sheet
            await showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (context) {
                return TaskDetils(task: task);
              },
            );
          },
          child: TaskTile(
            task: task,
            onCompleted: (val) async {
              await taskController.updateTask(task).then((value) {
                AppAlerts.displaySnackbar(
                  context,
                  val == true ? "Task completed".tr : "Task incompleted".tr,
                );
                return null;
              });
            },
          ),
        ),
        // No divider needed as we're using margin between items
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context, bool isCompleteTasks) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white.withOpacity(0.08), Colors.transparent],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
         
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withOpacity(0.25),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: isCompleteTasks
                  ? Lottie.asset(
                      "img/2.json",
                      frameRate: FrameRate(30),
                      repeat: false,
                      width: 50,
                      height: 50,
                    )
                  : Lottie.asset(
                      "img/1.json",
                      frameRate: FrameRate(30),
                      repeat: false,
                      width: 50,
                      height: 50,
                    ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Text(
                isCompleteTasks
                    ? "No completed tasks yet".tr
                    : "No pending tasks".tr,
                style: TextStyle(
                  color: ThemeColors.getTextSecondaryColor(context),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              isCompleteTasks
                  ? "Completed tasks appear here when you finish them".tr
                  : "Start by adding a new task".tr,
              style: TextStyle(
                color: ThemeColors.getTextTertiaryColor(context),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskList(
    BuildContext context,
    TaskController taskController,
    List<TaskModels> currentTasks,
  ) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withOpacity(0.05),
            Colors.transparent,
            Colors.black.withOpacity(0.02),
          ],
        ),
      ),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: currentTasks.length,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        itemBuilder: (context, index) {
          final task = currentTasks[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: _buildTaskItem(context, taskController, task, currentTasks),
          );
        },
      ),
    );
  }
}
