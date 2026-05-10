import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:list_todo/controllers/reminder_controller.dart';
import 'package:list_todo/utils/reminder_type.dart';
import 'package:list_todo/utils/theme_colors.dart';

class SelectReminder extends GetView<ReminderController> {
  const SelectReminder({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Get.locale?.languageCode == 'ar';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // عنوان القسم
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(
            children: [
              Icon(Icons.notifications, color: Colors.grey[600], size: 16),
              const SizedBox(width: 6),
              Text(
                "Reminders".tr,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
        ),

        // مفتاح التذكيرات
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!, width: 0.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.05),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(
                  Icons.alarm,
                  color: ThemeColors.getPrimaryColor(context),
                  size: 18,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Obx(
                    () => Text(
                      controller.hasReminder.value
                          ? "Reminders Activated".tr
                          : "Reminders Deactivated".tr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: controller.hasReminder.value
                            ? ThemeColors.getPrimaryColor(context)
                            : Colors.grey[800],
                      ),
                    ),
                  ),
                ),
                Obx(
                  () => Transform.scale(
                    scale: 0.7,
                    child: Switch(
                      value: controller.hasReminder.value,
                      onChanged: (value) {
                        controller.updateReminderStatus(value);
                        HapticFeedback.lightImpact();
                      },
                      activeThumbColor: ThemeColors.getPrimaryColor(context),
                      activeTrackColor: ThemeColors.getPrimaryColor(
                        context,
                      ).withOpacity(0.3),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // زر اختبار التنبيهات
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () async {
                try {
                  await controller.showTestNotification();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Test notification sent!'.tr),
                      backgroundColor: Colors.green,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Failed to send test notification'.tr),
                      backgroundColor: Colors.red,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[100],
                foregroundColor: Colors.blue[800],
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.notifications_active, size: 16),
              label: Text(
                'Test Notifications'.tr,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),

        // زر اختبار التنبيهات
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () async {
                try {
                  await controller.showTestNotification();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Test notification sent!'.tr),
                      backgroundColor: Colors.green,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Failed to send test notification'.tr),
                      backgroundColor: Colors.red,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[100],
                foregroundColor: Colors.blue[800],
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.notifications_active, size: 16),
              label: Text(
                'Test Notifications'.tr,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),

        // اختيار نوع التذكير
        Obx(() {
          if (!controller.hasReminder.value) return const SizedBox.shrink();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // عرض التذكير المختار
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _getReminderColor(
                      controller.selectedReminderType.value,
                    ).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _getReminderColor(
                        controller.selectedReminderType.value,
                      ).withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _getReminderIcon(controller.selectedReminderType.value),
                        color: _getReminderColor(
                          controller.selectedReminderType.value,
                        ),
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "${"Selected Reminder".tr}: ${controller.selectedReminderType.value.getLocalizedName(isArabic)}",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: _getReminderColor(
                            controller.selectedReminderType.value,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // شبكة أنواع التذكيرات
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: MediaQuery.of(context).size.width > 600
                        ? 6
                        : 4,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 1.3,
                  ),
                  itemCount: controller.availableReminderTypes.length,
                  itemBuilder: (context, index) {
                    final reminderType =
                        controller.availableReminderTypes[index];
                    final isSelected =
                        controller.selectedReminderType.value == reminderType;
                    final reminderColor = _getReminderColor(reminderType);

                    return Obx(() {
                      final currentIsSelected =
                          controller.selectedReminderType.value == reminderType;

                      return Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            controller.updateReminderType(reminderType);
                            HapticFeedback.lightImpact();
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            decoration: BoxDecoration(
                              gradient: currentIsSelected
                                  ? LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        reminderColor.withOpacity(0.2),
                                        reminderColor.withOpacity(0.1),
                                      ],
                                    )
                                  : null,
                              color: currentIsSelected ? null : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: currentIsSelected
                                    ? reminderColor
                                    : Colors.grey[300]!,
                                width: currentIsSelected ? 2 : 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: currentIsSelected
                                      ? reminderColor.withOpacity(0.3)
                                      : Colors.grey.withOpacity(0.1),
                                  blurRadius: currentIsSelected ? 8 : 4,
                                  offset: Offset(0, currentIsSelected ? 4 : 2),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: currentIsSelected
                                          ? reminderColor.withOpacity(0.15)
                                          : reminderColor.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Icon(
                                      _getReminderIcon(reminderType),
                                      color: currentIsSelected
                                          ? reminderColor
                                          : reminderColor,
                                      size: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Expanded(
                                    child: Text(
                                      reminderType.getLocalizedName(isArabic),
                                      style: TextStyle(
                                        fontSize: 7,
                                        fontWeight: currentIsSelected
                                            ? FontWeight.w700
                                            : FontWeight.w600,
                                        color: currentIsSelected
                                            ? reminderColor
                                            : Colors.grey[800],
                                      ),
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (currentIsSelected) ...[
                                    const SizedBox(height: 1),
                                    Container(
                                      padding: const EdgeInsets.all(1),
                                      decoration: BoxDecoration(
                                        color: reminderColor,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 6,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    });
                  },
                ),
              ),
            ],
          );
        }),
      ],
    );
  }

  // الحصول على أيقونة التذكير
  IconData _getReminderIcon(ReminderType type) {
    switch (type) {
      case ReminderType.none:
        return Icons.notifications_off;
      case ReminderType.onTime:
        return Icons.access_time;
      case ReminderType.fiveMinutes:
        return Icons.timer;
      case ReminderType.fifteenMinutes:
        return Icons.timer_outlined;
      case ReminderType.thirtyMinutes:
        return Icons.timer_rounded;
      case ReminderType.oneHour:
        return Icons.schedule;
      case ReminderType.twoHours:
        return Icons.schedule_send;
      case ReminderType.oneDay:
        return Icons.calendar_today;
      case ReminderType.custom:
        return Icons.settings;
    }
  }

  // الحصول على لون التذكير
  Color _getReminderColor(ReminderType type) {
    switch (type) {
      case ReminderType.none:
        return Colors.grey[600]!;
      case ReminderType.onTime:
        return Colors.blue[600]!;
      case ReminderType.fiveMinutes:
        return Colors.orange[600]!;
      case ReminderType.fifteenMinutes:
        return Colors.deepOrange[600]!;
      case ReminderType.thirtyMinutes:
        return Colors.red[600]!;
      case ReminderType.oneHour:
        return Colors.purple[600]!;
      case ReminderType.twoHours:
        return Colors.indigo[600]!;
      case ReminderType.oneDay:
        return Colors.teal[600]!;
      case ReminderType.custom:
        return Colors.cyan[600]!;
    }
  }
}
