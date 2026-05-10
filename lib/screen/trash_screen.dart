import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_todo/controllers/task_controller.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/utils/app_alerts.dart';
import 'package:list_todo/utils/theme_colors.dart';
import 'package:list_todo/widget/circle_container.dart';

class TrashScreen extends StatefulWidget {
  const TrashScreen({super.key});

  @override
  State<TrashScreen> createState() => _TrashScreenState();
}

class _TrashScreenState extends State<TrashScreen>
    with TickerProviderStateMixin {
  TaskController? _taskController;
  late AnimationController _animationController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animations
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _initializeController();
      }
    });
  }

  void _initializeController() {
    try {
      _taskController = Get.find<TaskController>();
      if (_taskController != null) {
        _taskController!.getDeletedTasks();
        _animationController.forward();
        _slideController.forward();
      } else {
        debugPrint('TaskController is null after Get.find');
        setState(() {});
      }
    } catch (e) {
      debugPrint('Error finding TaskController: $e');
      // Fallback: try to find controller again after a short delay
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          try {
            _taskController = Get.find<TaskController>();
            if (_taskController != null) {
              _taskController!.getDeletedTasks();
              _animationController.forward();
              _slideController.forward();
            } else {
              debugPrint('TaskController is still null after delay');
              setState(() {});
            }
          } catch (e) {
            debugPrint('Error finding TaskController after delay: $e');
            // Show error state
            setState(() {});
          }
        }
      });
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.getBackgroundColor(context),
      appBar: AppBar(
        backgroundColor: ThemeColors.getPrimaryColor(context),
        title: Text("سلة المحذوفات".tr),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              if (_taskController != null &&
                  _taskController!.deletedTasks.isNotEmpty) {
                _showEmptyTrashDialog();
              }
            },
            icon: const Icon(Icons.delete_forever_rounded),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          //  _buildSliverAppBar(),
          GetBuilder<TaskController>(
            builder: (controller) {
              try {
                _taskController = controller;

                if (controller.isLoading) {
                  return const SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(32.0),
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Color(0xFF6B46C1),
                          ),
                        ),
                      ),
                    ),
                  );
                }

                if (controller.deletedTasks.isEmpty) {
                  return SliverToBoxAdapter(child: _buildEmptyState());
                }

                return _buildTasksList();
              } catch (e) {
                debugPrint('Error in TrashScreen build: $e');
                return SliverToBoxAdapter(child: _buildErrorState());
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          height: MediaQuery.of(context).size.height * 0.6,
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.grey.withOpacity(0.1),
                      Colors.grey.withOpacity(0.05),
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.delete_outline,
                  size: 60,
                  color: ThemeColors.getTextTertiaryColor(context),
                ),
              ),
              const SizedBox(height: 32),
              Text(
                "السلة فارغة".tr,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: ThemeColors.getTextPrimaryColor(context),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "لا توجد مهام محذوفة حالياً".tr,
                style: TextStyle(
                  fontSize: 16,
                  color: ThemeColors.getTextSecondaryColor(context),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: ThemeColors.getPrimaryColor(context).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: ThemeColors.getPrimaryColor(
                      context,
                    ).withOpacity(0.2),
                  ),
                ),
                child: Text(
                  "المهام المحذوفة ستظهر هنا".tr,
                  style: TextStyle(
                    fontSize: 14,
                    color: ThemeColors.getPrimaryColor(context),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.error_outline, size: 40, color: Colors.red),
          ),
          const SizedBox(height: 24),
          Text(
            'خطأ في تحميل الصفحة'.tr,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: ThemeColors.getTextPrimaryColor(context),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'يرجى المحاولة مرة أخرى'.tr,
            style: TextStyle(
              fontSize: 16,
              color: ThemeColors.getTextSecondaryColor(context),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              _initializeController();
              setState(() {});
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: ThemeColors.getPrimaryColor(context),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.refresh, size: 20),
            label: Text('إعادة المحاولة'.tr),
          ),
        ],
      ),
    );
  }

  Widget _buildTasksList() {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (_taskController == null ||
              _taskController!.deletedTasks.isEmpty) {
            return const SizedBox.shrink();
          }
          final task = _taskController!.deletedTasks[index];
          return _buildModernTaskCard(task, index);
        },
        childCount: _taskController != null
            ? _taskController!.deletedTasks.length
            : 0,
      ),
    );
  }

  Widget _buildModernTaskCard(TaskModels task, int index) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: ThemeColors.getCardBackgroundColor(context),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: ThemeColors.getShadowColor(context),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
            border: Border.all(color: Colors.red.withOpacity(0.1), width: 1),
          ),
          child: ListTile(
            // Leading: Category icon
            leading: SizedBox(
              width: 40,
              height: 40,
              child: CircleContainer(
                color: task.category.color.withOpacity(0.2),
                child: Icon(
                  task.category.icon,
                  color: task.category.color,
                  size: 20,
                ),
              ),
            ),
            // Title and subtitle
            title: Text(
              task.title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: ThemeColors.getTextPrimaryColor(context),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (task.note.isNotEmpty) ...[
                  Text(
                    task.note,
                    style: TextStyle(
                      fontSize: 14,
                      color: ThemeColors.getTextTertiaryColor(context),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                ],
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 14,
                      color: ThemeColors.getTextTertiaryColor(context),
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        task.date,
                        style: TextStyle(
                          fontSize: 12,
                          color: ThemeColors.getTextSecondaryColor(context),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.access_time,
                      size: 14,
                      color: ThemeColors.getTextTertiaryColor(context),
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        task.time,
                        style: TextStyle(
                          fontSize: 12,
                          color: ThemeColors.getTextSecondaryColor(context),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            // Trailing: Action buttons
            trailing: SizedBox(
              width: 80,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Restore button (small)
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: IconButton(
                      onPressed: () => _restoreTask(task),
                      icon: const Icon(
                        Icons.restore,
                        color: Colors.green,
                        size: 16,
                      ),
                      tooltip: "استعادة".tr,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  // Delete button (small)
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: IconButton(
                      onPressed: () => _showPermanentDeleteDialog(task),
                      icon: const Icon(
                        Icons.delete_forever,
                        color: Colors.red,
                        size: 16,
                      ),
                      tooltip: "حذف نهائي".tr,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
        ),
      ),
    );
  }

  void _restoreTask(TaskModels task) async {
    try {
      if (_taskController != null) {
        await _taskController!.restoreFromTrash(task);
        AppAlerts.displaySnackbar(
          context,
          "تم استعادة المهمة بنجاح".tr,
          isSuccess: true,
        );
      }
    } catch (e) {
      AppAlerts.displaySnackbar(
        context,
        "خطأ في استعادة المهمة".tr,
        isError: true,
      );
    }
  }

  void _showPermanentDeleteDialog(TaskModels task) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.warning_amber_rounded,
                color: Colors.red,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                "تأكيد الحذف".tr,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: ThemeColors.getTextPrimaryColor(context),
                ),
              ),
            ),
          ],
        ),
        content: Text(
          "هل أنت متأكد من حذف هذه المهمة نهائياً؟ لا يمكن التراجع عن هذا الإجراء."
              .tr,
          style: TextStyle(
            fontSize: 16,
            color: ThemeColors.getTextSecondaryColor(context),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              "إلغاء".tr,
              style: TextStyle(
                fontSize: 16,
                color: ThemeColors.getTextTertiaryColor(context),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _permanentlyDeleteTask(task);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: Text(
              "حذف نهائي".tr,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  void _permanentlyDeleteTask(TaskModels task) async {
    try {
      if (_taskController != null) {
        await _taskController!.permanentlyDeleteTask(task);
        AppAlerts.displaySnackbar(
          context,
          "تم حذف المهمة نهائياً".tr,
          isSuccess: true,
        );
      }
    } catch (e) {
      AppAlerts.displaySnackbar(context, "خطأ في حذف المهمة".tr, isError: true);
    }
  }

  void _showEmptyTrashDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.delete_sweep,
                color: Colors.red,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                "إفراغ السلة".tr,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: ThemeColors.getTextPrimaryColor(context),
                ),
              ),
            ),
          ],
        ),
        content: Text(
          "هل أنت متأكد من إفراغ السلة؟ سيتم حذف جميع المهام المحذوفة نهائياً."
              .tr,
          style: TextStyle(
            fontSize: 16,
            color: ThemeColors.getTextSecondaryColor(context),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              "إلغاء".tr,
              style: TextStyle(
                fontSize: 16,
                color: ThemeColors.getTextTertiaryColor(context),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _emptyTrash();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: Text(
              "إفراغ السلة".tr,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  void _emptyTrash() async {
    try {
      if (_taskController != null) {
        await _taskController!.emptyTrash();
        AppAlerts.displaySnackbar(
          context,
          "تم إفراغ السلة بنجاح".tr,
          isSuccess: true,
        );
      }
    } catch (e) {
      AppAlerts.displaySnackbar(
        context,
        "خطأ في إفراغ السلة".tr,
        isError: true,
      );
    }
  }
}
