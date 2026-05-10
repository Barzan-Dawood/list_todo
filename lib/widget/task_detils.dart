import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/controllers/task_controller.dart';
import 'package:list_todo/utils/app_alerts.dart';
import 'package:list_todo/screen/edit_task_screen.dart';
import 'package:list_todo/utils/task_categre.dart';
import 'package:list_todo/widget/helper.dart';
import 'package:list_todo/utils/theme_colors.dart';

class TaskDetils extends StatefulWidget {
  const TaskDetils({super.key, required this.task});
  final TaskModels task;

  @override
  State<TaskDetils> createState() => _TaskDetilsState();
}

class _TaskDetilsState extends State<TaskDetils> {
  late TaskController _taskController;

  @override
  void initState() {
    super.initState();
    _taskController = Get.find<TaskController>();
  }

  @override
  Widget build(BuildContext context) {
    // الحصول على أبعاد الشاشة
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;
    final isLargeScreen = screenSize.width > 900;

    return Scaffold(
      backgroundColor: ThemeColors.getBackgroundColor(context),
      appBar: _buildAppBar(),
      body: GetBuilder<TaskController>(
        builder: (controller) => SafeArea(
          child: isLargeScreen
              ? _buildLargeScreenLayout()
              : _buildMobileLayout(),
        ),
      ),
    );
  }

  // تخطيط للشاشات الكبيرة (أجهزة سطح المكتب)
  Widget _buildLargeScreenLayout() {
    return Row(
      children: [
        // العمود الأيسر - المحتوى الرئيسي
        Expanded(
          flex: 2,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeroSection(),
                const SizedBox(height: 30),
                _buildDetailsSection(),
                const SizedBox(height: 30),
                if (_updatedTask.note.isNotEmpty) ...[
                  _buildNoteSection(),
                  const SizedBox(height: 30),
                ],
              ],
            ),
          ),
        ),
        // العمود الأيمن - الأزرار
        Container(
          width: 300,
          padding: const EdgeInsets.all(30.0),
          decoration: BoxDecoration(
            color: ThemeColors.getBackgroundColor(context),
            border: Border(
              left: BorderSide(
                color: ThemeColors.getDividerColor(context),
                width: 1,
              ),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [_buildActionButtons()],
          ),
        ),
      ],
    );
  }

  // تخطيط للشاشات الصغيرة (الهواتف)
  Widget _buildMobileLayout() {
    return Column(
      children: [
        // المحتوى القابل للتمرير
        Expanded(
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeroSection(),
                const SizedBox(height: 20),
                _buildDetailsSection(),
                const SizedBox(height: 20),
                if (_updatedTask.note.isNotEmpty) ...[
                  _buildNoteSection(),
                  const SizedBox(height: 20),
                ],
                // مساحة إضافية في الأسفل لتجنب تداخل المحتوى مع الأزرار
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        // الأزرار الثابتة في الأسفل
        Container(
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: ThemeColors.getBackgroundColor(context),
            boxShadow: [
              BoxShadow(
                color: ThemeColors.getShadowColor(context),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: _buildActionButtons(),
        ),
      ],
    );
  }

  // الحصول على المهمة المحدثة من TaskController
  TaskModels get _updatedTask {
    final taskIndex = _taskController.tasks.indexWhere(
      (t) => t.id == widget.task.id,
    );
    if (taskIndex != -1) {
      return _taskController.tasks[taskIndex];
    }
    return widget.task;
  }

  // شريط التطبيق المحسن
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: ThemeColors.getPrimaryColor(context),
      elevation: 0,
      centerTitle: true,
      toolbarHeight: 100, // زيادة ارتفاع AppBar
      title: Padding(
        padding: const EdgeInsets.only(top: 20), // إضافة padding للعنوان
        child: Text(
          "Task Details".tr,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      leading: Container(
        margin: const EdgeInsets.only(
          left: 8,
          top: 20, // إضافة top margin للزر الخلف
          bottom: 8,
        ),
        decoration: BoxDecoration(
          color: ThemeColors.getCardBackgroundColor(context).withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(
            right: 8,
            top: 20, // إضافة top margin للقائمة
            bottom: 8,
          ),
          decoration: BoxDecoration(
            color: ThemeColors.getCardBackgroundColor(context).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) => _handleMenuAction(value),
            itemBuilder: (context) => [
              _buildMenuItem(
                'edit',
                Icons.edit,
                'Edit Task'.tr,
                _updatedTask.category.color,
              ),
              _buildMenuItem(
                'copy',
                Icons.copy,
                'Copy Task'.tr,
                _updatedTask.category.color,
              ),
              _buildMenuItem(
                'delete',
                Icons.delete,
                'Delete Task'.tr,
                Colors.red,
              ),
            ],
          ),
        ),
      ],
    );
  }

  PopupMenuItem<String> _buildMenuItem(
    String value,
    IconData icon,
    String title,
    Color color,
  ) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              color: color == Colors.red
                  ? Colors.red
                  : ThemeColors.getTextPrimaryColor(context),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    // الحصول على أبعاد الشاشة للتجاوب
    final screenSize = MediaQuery.of(context).size;
    final isLargeScreen = screenSize.width > 900;
    final isTablet = screenSize.width > 600;

    // تعديل الأحجام حسب حجم الشاشة
    final containerPadding = isLargeScreen ? 25.0 : (isTablet ? 20.0 : 15.0);
    final iconSize = isLargeScreen ? 28.0 : (isTablet ? 24.0 : 22.0);
    final titleFontSize = isLargeScreen ? 16.0 : (isTablet ? 15.0 : 14.0);
    final labelFontSize = isLargeScreen ? 14.0 : (isTablet ? 13.0 : 12.0);
    final smallIconSize = isLargeScreen ? 14.0 : (isTablet ? 13.0 : 12.0);

    return Container(
      padding: EdgeInsets.all(containerPadding),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _updatedTask.category.color.withOpacity(0.25),
            _updatedTask.category.color.withOpacity(0.08),
            ThemeColors.getCardBackgroundColor(context).withOpacity(0.9),
          ],
          stops: const [0.0, 0.7, 1.0],
        ),
        borderRadius: BorderRadius.circular(isLargeScreen ? 20 : 15),
        border: Border.all(
          color: _updatedTask.category.color.withOpacity(0.15),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: _updatedTask.category.color.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
            spreadRadius: 1,
          ),
          BoxShadow(
            color: ThemeColors.getCardBackgroundColor(context).withOpacity(0.9),
            blurRadius: 3,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: Row(
        children: [
          // أيقونة الفئة المصغرة
          Container(
            padding: EdgeInsets.all(isLargeScreen ? 12 : 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  ThemeColors.getCardBackgroundColor(context),
                  _updatedTask.category.color.withOpacity(0.08),
                ],
              ),
              shape: BoxShape.circle,
              border: Border.all(
                color: _updatedTask.category.color.withOpacity(0.2),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: _updatedTask.category.color.withOpacity(0.2),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                  spreadRadius: 0.5,
                ),
                BoxShadow(
                  color: ThemeColors.getCardBackgroundColor(
                    context,
                  ).withOpacity(0.8),
                  blurRadius: 4,
                  offset: const Offset(0, -1),
                ),
              ],
            ),
            child: Icon(
              _updatedTask.category.icon,
              color: _updatedTask.category.color,
              size: iconSize,
            ),
          ),
          SizedBox(width: isLargeScreen ? 20 : 15),
          // عنوان المهمة والفئة المصغر
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // عنوان المهمة
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isLargeScreen ? 15 : 10,
                    vertical: isLargeScreen ? 10 : 6,
                  ),
                  decoration: BoxDecoration(
                    color: ThemeColors.getCardBackgroundColor(
                      context,
                    ).withOpacity(0.8),
                    borderRadius: BorderRadius.circular(
                      isLargeScreen ? 15 : 10,
                    ),
                    border: Border.all(
                      color: _updatedTask.category.color.withOpacity(0.15),
                      width: 0.8,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(isLargeScreen ? 5 : 3),
                        decoration: BoxDecoration(
                          color: _updatedTask.category.color.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(
                            isLargeScreen ? 6 : 4,
                          ),
                        ),
                        child: Icon(
                          Icons.title,
                          size: smallIconSize,
                          color: _updatedTask.category.color,
                        ),
                      ),
                      SizedBox(width: isLargeScreen ? 10 : 6),
                      Text(
                        "العنوان: ",
                        style: TextStyle(
                          fontSize: labelFontSize,
                          fontWeight: FontWeight.w600,
                          color: _updatedTask.category.color,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          _updatedTask.title,
                          style: TextStyle(
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.bold,
                            color: _updatedTask.category.color,
                          ),
                          maxLines: isLargeScreen ? 3 : 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: isLargeScreen ? 12 : 8),
                // الفئة
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isLargeScreen ? 15 : 10,
                    vertical: isLargeScreen ? 10 : 6,
                  ),
                  decoration: BoxDecoration(
                    color: ThemeColors.getCardBackgroundColor(
                      context,
                    ).withOpacity(0.8),
                    borderRadius: BorderRadius.circular(
                      isLargeScreen ? 15 : 10,
                    ),
                    border: Border.all(
                      color: _updatedTask.category.color.withOpacity(0.15),
                      width: 0.8,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(isLargeScreen ? 5 : 3),
                        decoration: BoxDecoration(
                          color: _updatedTask.category.color.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(
                            isLargeScreen ? 6 : 4,
                          ),
                        ),
                        child: Icon(
                          Icons.category,
                          size: smallIconSize,
                          color: _updatedTask.category.color,
                        ),
                      ),
                      SizedBox(width: isLargeScreen ? 10 : 6),
                      Text(
                        "الفئة: ",
                        style: TextStyle(
                          fontSize: labelFontSize,
                          fontWeight: FontWeight.w600,
                          color: _updatedTask.category.color,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isLargeScreen ? 12 : 8,
                          vertical: isLargeScreen ? 6 : 4,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              _updatedTask.category.color.withOpacity(0.15),
                              _updatedTask.category.color.withOpacity(0.08),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(
                            isLargeScreen ? 15 : 12,
                          ),
                          border: Border.all(
                            color: _updatedTask.category.color.withOpacity(0.2),
                            width: 0.8,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: _updatedTask.category.color.withOpacity(
                                0.08,
                              ),
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Text(
                          _getCategoryName(_updatedTask.category.name),
                          style: TextStyle(
                            fontSize: isLargeScreen ? 13 : 11,
                            fontWeight: FontWeight.w600,
                            color: _updatedTask.category.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // قسم التفاصيل المحسن
  Widget _buildDetailsSection() {
    // الحصول على أبعاد الشاشة للتجاوب
    final screenSize = MediaQuery.of(context).size;
    final isLargeScreen = screenSize.width > 900;
    final isTablet = screenSize.width > 600;

    // تعديل الأحجام حسب حجم الشاشة
    final containerPadding = isLargeScreen ? 25.0 : (isTablet ? 20.0 : 15.0);
    final borderRadius = isLargeScreen ? 20.0 : 15.0;
    final titleFontSize = isLargeScreen ? 14.0 : (isTablet ? 13.0 : 12.0);
    final detailFontSize = isLargeScreen ? 16.0 : (isTablet ? 15.0 : 14.0);
    final iconSize = isLargeScreen ? 16.0 : (isTablet ? 15.0 : 14.0);
    final smallIconSize = isLargeScreen ? 14.0 : (isTablet ? 13.0 : 12.0);

    return Container(
      padding: EdgeInsets.all(containerPadding),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _updatedTask.category.color.withOpacity(0.25),
            _updatedTask.category.color.withOpacity(0.08),
            ThemeColors.getCardBackgroundColor(context).withOpacity(0.9),
          ],
          stops: const [0.0, 0.7, 1.0],
        ),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: _updatedTask.category.color.withOpacity(0.15),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: _updatedTask.category.color.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
            spreadRadius: 1,
          ),
          BoxShadow(
            color: ThemeColors.getCardBackgroundColor(context).withOpacity(0.9),
            blurRadius: 3,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // عنوان القسم
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: isLargeScreen ? 15 : 10,
              vertical: isLargeScreen ? 10 : 6,
            ),
            decoration: BoxDecoration(
              color: ThemeColors.getCardBackgroundColor(
                context,
              ).withOpacity(0.8),
              borderRadius: BorderRadius.circular(isLargeScreen ? 15 : 10),
              border: Border.all(
                color: _updatedTask.category.color.withOpacity(0.15),
                width: 0.8,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(isLargeScreen ? 5 : 3),
                  decoration: BoxDecoration(
                    color: _updatedTask.category.color.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(isLargeScreen ? 6 : 4),
                  ),
                  child: Icon(
                    Icons.info_outline,
                    size: smallIconSize,
                    color: _updatedTask.category.color,
                  ),
                ),
                SizedBox(width: isLargeScreen ? 10 : 6),
                Text(
                  "معلومات المهمة: ",
                  style: TextStyle(
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.w600,
                    color: _updatedTask.category.color,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: isLargeScreen ? 20 : 12),
          // الوقت
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            decoration: BoxDecoration(
              color: ThemeColors.getCardBackgroundColor(
                context,
              ).withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.blue.withOpacity(0.15),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Icon(Icons.access_time, size: 14, color: Colors.blue),
                ),
                const SizedBox(width: 8),
                Text(
                  "الوقت: ",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue,
                  ),
                ),
                Expanded(
                  child: Text(
                    _formatTimeForDisplay(_updatedTask.time),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // التاريخ
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            decoration: BoxDecoration(
              color: ThemeColors.getCardBackgroundColor(
                context,
              ).withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.purple.withOpacity(0.15),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.purple.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Icon(
                    Icons.calendar_today,
                    size: 14,
                    color: Colors.purple,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "التاريخ: ",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.purple,
                  ),
                ),
                Expanded(
                  child: Text(
                    _formatDateForDisplay(_updatedTask.date),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // الحالة
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            decoration: BoxDecoration(
              color: ThemeColors.getCardBackgroundColor(
                context,
              ).withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color:
                    (_updatedTask.isComplete.value
                            ? Colors.green
                            : Colors.orange)
                        .withOpacity(0.15),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color:
                        (_updatedTask.isComplete.value
                                ? Colors.green
                                : Colors.orange)
                            .withOpacity(0.08),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Icon(
                    _updatedTask.isComplete.value
                        ? Icons.check_circle
                        : Icons.schedule,
                    size: 14,
                    color: _updatedTask.isComplete.value
                        ? Colors.green
                        : Colors.orange,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "الحالة: ",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _updatedTask.isComplete.value
                        ? Colors.green
                        : Colors.orange,
                  ),
                ),
                Expanded(
                  child: Text(
                    _updatedTask.isComplete.value ? "مكتملة" : "قيد التنفيذ",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: _updatedTask.isComplete.value
                          ? Colors.green
                          : Colors.orange,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    bool isFullWidth = false,
  }) {
    return Container(
      width: isFullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: ThemeColors.getCardBackgroundColor(context).withOpacity(0.8),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.15), width: 0.8),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.08),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [color.withOpacity(0.15), color.withOpacity(0.08)],
              ),
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.2), width: 1),
            ),
            child: Icon(icon, color: color, size: 14),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: color,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // قسم الملاحظات المحسن
  Widget _buildNoteSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ThemeColors.getCardBackgroundColor(context),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: ThemeColors.getShadowColor(context),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // عنوان القسم
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _updatedTask.category.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.note,
                  color: _updatedTask.category.color,
                  size: 24,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                "Notes".tr,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: _updatedTask.category.color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          // محتوى الملاحظة
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _updatedTask.category.color.withOpacity(0.1),
                  _updatedTask.category.color.withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: _updatedTask.category.color.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Text(
              _updatedTask.note,
              style: TextStyle(
                fontSize: 16,
                color: ThemeColors.getTextPrimaryColor(context),
                height: 1.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // أزرار الإجراءات المحسنة
  Widget _buildActionButtons() {
    // الحصول على أبعاد الشاشة للتجاوب
    final screenSize = MediaQuery.of(context).size;
    final isLargeScreen = screenSize.width > 900;
    final isTablet = screenSize.width > 600;

    // تعديل التخطيط حسب حجم الشاشة
    if (isLargeScreen) {
      // للشاشات الكبيرة - أزرار عمودية
      return Column(
        children: [
          _buildActionButton(
            icon: _updatedTask.isComplete.value
                ? Icons.undo
                : Icons.check_circle,
            title: _updatedTask.isComplete.value
                ? "إلغاء الإكمال"
                : "إكمال المهمة",
            color: _updatedTask.isComplete.value ? Colors.orange : Colors.green,
            onPressed: _toggleTaskCompletion,
          ),
          const SizedBox(height: 20),
          _buildActionButton(
            icon: Icons.copy,
            title: "نسخ المهمة",
            color: Colors.blue,
            onPressed: _copyTask,
          ),
        ],
      );
    } else {
      // للشاشات الصغيرة - أزرار أفقية
      return Row(
        children: [
          Expanded(
            child: _buildActionButton(
              icon: _updatedTask.isComplete.value
                  ? Icons.undo
                  : Icons.check_circle,
              title: _updatedTask.isComplete.value
                  ? "إلغاء الإكمال"
                  : "إكمال المهمة",
              color: _updatedTask.isComplete.value
                  ? Colors.orange
                  : Colors.green,
              onPressed: _toggleTaskCompletion,
            ),
          ),
          SizedBox(width: isTablet ? 20 : 15),
          Expanded(
            child: _buildActionButton(
              icon: Icons.copy,
              title: "نسخ المهمة",
              color: Colors.blue,
              onPressed: _copyTask,
            ),
          ),
        ],
      );
    }
  }

  Widget _buildActionButton({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onPressed,
  }) {
    // الحصول على أبعاد الشاشة للتجاوب
    final screenSize = MediaQuery.of(context).size;
    final isLargeScreen = screenSize.width > 900;
    final isTablet = screenSize.width > 600;

    // تعديل الأحجام حسب حجم الشاشة
    final buttonHeight = isLargeScreen ? 70.0 : (isTablet ? 60.0 : 55.0);
    final borderRadius = isLargeScreen ? 15.0 : 12.0;
    final iconSize = isLargeScreen ? 26.0 : (isTablet ? 24.0 : 22.0);
    final fontSize = isLargeScreen ? 18.0 : (isTablet ? 17.0 : 16.0);
    final spacing = isLargeScreen ? 12.0 : 8.0;

    return Container(
      height: buttonHeight,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(borderRadius),
          onTap: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: iconSize),
              SizedBox(width: spacing),
              Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: fontSize,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // معالجة إجراءات القائمة
  void _handleMenuAction(String action) {
    switch (action) {
      case 'edit':
        _editTask();
        break;
      case 'copy':
        _copyTask();
        break;
      case 'delete':
        _deleteTask();
        break;
    }
  }

  // تبديل حالة إكمال المهمة
  void _toggleTaskCompletion() async {
    try {
      // حفظ الحالة الحالية قبل التحديث
      final wasCompleted = _updatedTask.isComplete.value;

      await _taskController.updateTask(_updatedTask);

      // عرض الرسالة الصحيحة بناءً على الحالة السابقة
      AppAlerts.displaySnackbar(
        context,
        wasCompleted
            ? "Task completion cancelled".tr
            : "Task completed successfully".tr,
        isSuccess: true,
      );
      _taskController.update();
    } catch (e) {
      AppAlerts.displaySnackbar(
        context,
        "Error updating task".tr,
        isError: true,
      );
    }
  }

  // نسخ المهمة
  void _copyTask() {
    final status = _updatedTask.isComplete.value
        ? "Completed".tr
        : "In Progress".tr;
    final copyText =
        '''
${"Task".tr}: ${_updatedTask.title}
${"Status".tr}: $status
${"Time".tr}: ${_formatTimeForDisplay(_updatedTask.time)}
${"Date".tr}: ${_formatDateForDisplay(_updatedTask.date)}
${"Category".tr}: ${_getCategoryName(_updatedTask.category.name)}
${_updatedTask.note.isNotEmpty ? '${"Notes".tr}: ${_updatedTask.note}' : ''}
    ''';

    // نسخ النص إلى الحافظة
    Clipboard.setData(ClipboardData(text: copyText));

    // إظهار رسالة نجاح النسخ
    AppAlerts.displaySnackbar(
      context,
      "Task copied successfully".tr,
      isSuccess: true,
    );
  }

  // تعديل المهمة
  void _editTask() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => EditTaskScreen(task: _updatedTask),
      ),
    );

    // إذا تم التعديل بنجاح، قم بتحديث الواجهة
    if (result == true) {
      // إظهار رسالة نجاح
      AppAlerts.displaySnackbar(
        context,
        "Task details updated successfully".tr,
        isSuccess: true,
      );

      // تحديث قوائم المهام في TaskController
      _taskController.refreshFilteredLists();

      // تحديث الواجهة تلقائياً من خلال Obx
      _taskController.update();

      // إعادة تحميل المهام من قاعدة البيانات لضمان التحديث
      await _taskController.getTasks();
    }
  }

  // حذف المهمة
  void _deleteTask() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.warning, color: Colors.red, size: 24),
            ),
            const SizedBox(width: 15),
            Text(
              "Delete Task".tr,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        content: Text(
          "This task will be permanently deleted".tr,
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              "Cancel".tr,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
              try {
                await _taskController.deleteTask(_updatedTask);
                Navigator.of(context).pop();
                AppAlerts.displaySnackbar(
                  context,
                  "Task deleted successfully".tr,
                  isSuccess: true,
                );
              } catch (e) {
                AppAlerts.displaySnackbar(
                  context,
                  "Error deleting task".tr,
                  isError: true,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            child: Text(
              "Delete".tr,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  // الحصول على اسم الفئة حسب اللغة
  String _getCategoryName(String categoryName) {
    final isArabic = Get.locale?.languageCode == 'ar';
    final category = TaskCategory.values.firstWhere(
      (cat) => cat.name == categoryName,
      orElse: () => TaskCategory.work,
    );
    return category.getDisplayName(isArabic);
  }

  // إعادة تنسيق الوقت حسب اللغة الحالية
  String _formatTimeForDisplay(String timeString) {
    try {
      // محاولة تحليل الوقت من النص المحفوظ
      final time = _parseTimeString(timeString);
      // إعادة تنسيق الوقت حسب اللغة الحالية
      return Helpers.timeToString(time);
    } catch (e) {
      // إذا فشل التحليل، إرجاع النص الأصلي
      return timeString;
    }
  }

  // إعادة تنسيق التاريخ حسب اللغة الحالية
  String _formatDateForDisplay(String dateString) {
    try {
      // محاولة تحليل التاريخ من النص المحفوظ
      final date = _parseDateString(dateString);
      // إعادة تنسيق التاريخ حسب اللغة الحالية
      return Helpers.formatDate(date);
    } catch (e) {
      // إذا فشل التحليل، إرجاع النص الأصلي
      return dateString;
    }
  }

  // تحليل النص إلى TimeOfDay
  TimeOfDay _parseTimeString(String timeString) {
    try {
      // محاولة تحليل الوقت باستخدام التنسيق الحالي
      final time = Helpers.getTimeFormat().parse(timeString);
      return TimeOfDay(hour: time.hour, minute: time.minute);
    } catch (e) {
      // إذا فشل، محاولة تحليل بتنسيق 24 ساعة
      try {
        final parts = timeString.split(':');
        if (parts.length == 2) {
          final hour = int.parse(parts[0]);
          final minute = int.parse(parts[1]);
          return TimeOfDay(hour: hour, minute: minute);
        }
      } catch (e2) {
        // إذا فشل كل شيء، إرجاع الوقت الحالي
      }
      return TimeOfDay.now();
    }
  }

  // تحليل النص إلى DateTime
  DateTime _parseDateString(String dateString) {
    try {
      // محاولة تحليل التاريخ باستخدام التنسيق الحالي
      return Helpers.getDateFormat().parse(dateString);
    } catch (e) {
      // إذا فشل، محاولة تحليل بتنسيق ISO
      try {
        return DateTime.parse(dateString);
      } catch (e2) {
        // إذا فشل كل شيء، إرجاع التاريخ الحالي
        return DateTime.now();
      }
    }
  }
}
