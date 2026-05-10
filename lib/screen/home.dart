// ignore_for_file: unnecessary_const

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:list_todo/language/lang_controller.dart';
import 'package:list_todo/controllers/task_controller.dart';
import 'package:list_todo/controllers/date_controller.dart';
import 'package:list_todo/controllers/theme_controller.dart';
import 'package:list_todo/widget/display_listview_task.dart';
import 'package:list_todo/widget/helper.dart';
import 'package:list_todo/widget/mytxt.dart';
import 'package:list_todo/utils/theme_colors.dart';
import 'package:list_todo/screen/trash_screen.dart';

class Home extends StatefulWidget {
  static Home builder(BuildContext context, GoRouterState state) =>
      const Home();
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with WidgetsBindingObserver {
  late TaskController controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    controller = Get.find<TaskController>();

    // Refresh tasks when screen is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        controller.getTasks();
        // Initialize date filtering
        final dateController = Get.find<DateController>();
        controller.onDateChanged(dateController.selectedDate);
        // Force UI update
        controller.update();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    // Refresh tasks when app resumes or when returning to this screen
    if (state == AppLifecycleState.resumed && mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          controller.getTasks();
          // Update date filtering
          final dateController = Get.find<DateController>();
          controller.onDateChanged(dateController.selectedDate);
          // Force UI update
          controller.update();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Safely find controllers with fallbacks
    DateController? dateController;
    MyLangController? myLangController;

    try {
      dateController = Get.find<DateController>();
      myLangController = Get.find<MyLangController>();
    } catch (e) {
      debugPrint('Controller not found: $e');
      // Return loading widget if controllers are not ready
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final selecteddate = dateController.selectedDate;

    return Scaffold(
      backgroundColor: ThemeColors.getBackgroundColor(context),
      appBar: AppBar(
        backgroundColor: ThemeColors.getPrimaryColor(context),
        elevation: 0,
        title: MyTxt(
          text: "List ToDo".tr,
          size: 25,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        // Removed gradient for a calmer solid color app bar
      ),
      drawer: _buildDrawer(context, myLangController),
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                height: MediaQuery.sizeOf(context).height * 0.25,
                width: MediaQuery.sizeOf(context).width,
                decoration: BoxDecoration(
                  gradient: ThemeColors.getHeaderGradient(context),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.25),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            Helpers.selectDate(context, dateController!),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                        ),
                        icon: const Icon(
                          Icons.calendar_today,
                          color: Colors.white,
                          size: 18,
                        ),
                        label: GetBuilder<MyLangController>(
                          builder: (langController) => Text(
                            Helpers.formatDate(selecteddate),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: SafeArea(
              child: controller.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.pending_actions,
                                  color: ThemeColors.getSuccessColor(context),
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                MyTxt(
                                  text: "Not Completed".tr,
                                  size: 18,
                                  fontWeight: FontWeight.bold,
                                  color: ThemeColors.getSuccessColor(context),
                                ),
                              ],
                            ),
                          ),

                          ListViewTask(
                            ThemeColors.getIncompleteTaskColor(context),
                          ),
                          const SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.task_alt,
                                  color: ThemeColors.getAccentColor(context),
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                MyTxt(
                                  text: "Completed".tr,
                                  size: 18,
                                  fontWeight: FontWeight.bold,
                                  color: ThemeColors.getAccentColor(context),
                                ),
                              ],
                            ),
                          ),

                          ListViewTask(
                            ThemeColors.getCompletedTaskColor(context),
                            isCompleteTasks: true,
                          ),
                          const SizedBox(height: 15),
                        ],
                      ),
                    ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed("/add");
        },
        backgroundColor: ThemeColors.getPrimaryColor(context),
        foregroundColor: Colors.white,
        elevation: 8,
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }

  Widget _drawerTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    final primary = iconColor ?? ThemeColors.getPrimaryColor(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: ThemeColors.getBackgroundColor(context),
              border: Border.all(color: ThemeColors.getDividerColor(context)),
            ),
            child: Row(
              children: [
                Icon(icon, size: 20, color: primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: ThemeColors.getTextPrimaryColor(context),
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: 18,
                  color: ThemeColors.getTextTertiaryColor(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openTrash(BuildContext context) {
    try {
      Get.to(() => const TrashScreen());
    } catch (e) {
      debugPrint('Error navigating to trash with Get.to: $e');
      try {
        Get.toNamed("/trash");
      } catch (e2) {
        debugPrint('Error navigating to trash with Get.toNamed: $e2');
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => const TrashScreen()));
      }
    }
  }

  // Drawer — عرض أصغر وقائمة مرتبة
  Widget _buildDrawer(BuildContext context, MyLangController myLangController) {
    final w = MediaQuery.sizeOf(context).width;
    final drawerWidth = (w * 0.68).clamp(196.0, 228.0);

    return Drawer(
      width: drawerWidth,
      backgroundColor: ThemeColors.getCardBackgroundColor(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(14)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: ThemeColors.getHeaderGradient(context),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: ThemeColors.getPrimaryColor(
                        context,
                      ).withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.22),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.check_circle_outline_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "List ToDo".tr,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.2,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Divider(
                height: 1,
                color: ThemeColors.getDividerColor(context),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(10, 6, 10, 12),
                children: [
                  _drawerTile(
                    context,
                    icon: Icons.language_rounded,
                    title: "Choose Language".tr,
                    onTap: () {
                      Navigator.pop(context);
                      _showLanguageDialog(context, myLangController);
                    },
                  ),
                  const SizedBox(height: 6),
                  Obx(() {
                    final themeController = Get.find<ThemeController>();
                    return _drawerTile(
                      context,
                      icon: themeController.isDarkMode
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_rounded,
                      title: themeController.isDarkMode
                          ? "theme_light_mode".tr
                          : "theme_dark_mode".tr,
                      onTap: () {
                        themeController.toggleTheme();
                      },
                    );
                  }),
                  const SizedBox(height: 10),
                  _drawerTile(
                    context,
                    icon: Icons.info_outline_rounded,
                    title: "About App".tr,
                    onTap: () {
                      Navigator.pop(context);
                      Get.toNamed("/about");
                    },
                  ),
                  const SizedBox(height: 4),
                  _drawerTile(
                    context,
                    icon: Icons.policy_outlined,
                    title: "Privacy Policy".tr,
                    onTap: () {
                      Navigator.pop(context);
                      Get.toNamed("/privacy");
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Divider(
                      height: 1,
                      indent: 6,
                      endIndent: 6,
                      color: ThemeColors.getDividerColor(context),
                    ),
                  ),
                  _drawerTile(
                    context,
                    icon: Icons.delete_outline_rounded,
                    title: "trash_bin_title".tr,
                    iconColor: ThemeColors.getErrorColor(context),
                    onTap: () {
                      Navigator.pop(context);
                      _openTrash(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Extracted language dialog to reduce complexity
  void _showLanguageDialog(
    BuildContext context,
    MyLangController myLangController,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: ThemeColors.getCardBackgroundColor(context),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Center(
            child: Text(
              "Choose Language".tr,
              style: TextStyle(
                color: ThemeColors.getTextPrimaryColor(context),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          actions: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        ThemeColors.getPrimaryColor(context).withOpacity(0.1),
                        ThemeColors.getPrimaryGradientColor(
                          context,
                        ).withOpacity(0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: ThemeColors.getPrimaryColor(
                        context,
                      ).withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: TextButton(
                    onPressed: () {
                      myLangController.changeLang("ar");
                      Get.back();
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      foregroundColor: ThemeColors.getPrimaryColor(context),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      "language_option_arabic".tr,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        ThemeColors.getPrimaryColor(context).withOpacity(0.1),
                        ThemeColors.getPrimaryGradientColor(
                          context,
                        ).withOpacity(0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: ThemeColors.getPrimaryColor(
                        context,
                      ).withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: TextButton(
                    onPressed: () {
                      myLangController.changeLang("en");
                      Get.back();
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      foregroundColor: ThemeColors.getPrimaryColor(context),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      "language_option_english".tr,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ],
        );
      },
    );
  }
}
