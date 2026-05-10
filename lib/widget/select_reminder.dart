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
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
                  color: ThemeColors.getTextPrimaryColor(context),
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
              color: ThemeColors.getCardBackgroundColor(context),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: ThemeColors.getDividerColor(context),
                width: 0.7,
              ),
              boxShadow: [
                BoxShadow(
                  color: ThemeColors.getShadowColor(context),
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
                            : ThemeColors.getTextPrimaryColor(context),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        _getReminderIcon(controller.selectedReminderType.value),
                        color: _getReminderColor(
                          controller.selectedReminderType.value,
                        ),
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "${"Selected Reminder".tr}: ${controller.selectedReminderType.value.getLocalizedName(isArabic)}",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            height: 1.35,
                            color: _getReminderColor(
                              controller.selectedReminderType.value,
                            ),
                          ),
                          maxLines: 4,
                          softWrap: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // شبكة التذكيرات: دائماً 3 أعمدة، أحجام تتفاعل مع عرض الشاشة
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    const int columns = 3;

                    final maxW = constraints.maxWidth;
                    if (maxW < 8) return const SizedBox.shrink();

                    final spacing = (maxW * 0.011).clamp(2.0, 7.0);
                    final cellApprox =
                        (maxW - spacing * (columns - 1)) / columns;
                    final scale = (cellApprox / 168).clamp(0.4, 0.68);
                    // أزرار أصغر بكثير — خلية عريضة ومنخفضة
                    final aspectRatio = (2.05 + cellApprox * 0.00145).clamp(
                      1.95,
                      3.05,
                    );

                    final radius = (4 * scale).clamp(3.5, 6.5);
                    final iconBoxRadius = (3 * scale).clamp(2.5, 5.0);
                    final iconSize = (7.5 * scale).clamp(7.0, 10.5);
                    final fontSize = (5.85 * scale).clamp(6.0, 8.2);
                    final lineHeight =
                        (1.02 + 0.02 * (scale - 1).clamp(-0.35, 0.22));
                    final padH = (0.65 * scale).clamp(0.5, 1.8);
                    final padTop = (1.1 * scale).clamp(1.0, 3.0);
                    final padBottom = (0.65 * scale).clamp(0.5, 2.2);
                    final gapIconText = (0.25 * scale).clamp(0.0, 1.2);
                    final badge = (7.5 * scale).clamp(7.0, 11.5);
                    final badgeIcon = (4.8 * scale).clamp(4.5, 7.5);
                    final insetIconBox = (1.0 * scale).clamp(0.75, 2.5);
                    final ts = MediaQuery.textScalerOf(context);

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: spacing,
                        mainAxisSpacing: spacing,
                        childAspectRatio: aspectRatio,
                      ),
                      itemCount: controller.availableReminderTypes.length,
                      itemBuilder: (context, index) {
                        final reminderType =
                            controller.availableReminderTypes[index];
                        final reminderColor = _getReminderColor(reminderType);

                        return Obx(() {
                          final currentIsSelected =
                              controller.selectedReminderType.value ==
                              reminderType;

                          return Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                controller.updateReminderType(reminderType);
                                HapticFeedback.lightImpact();
                              },
                              borderRadius: BorderRadius.circular(radius),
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
                                  color: currentIsSelected
                                      ? null
                                      : ThemeColors.getCardBackgroundColor(
                                          context,
                                        ),
                                  borderRadius: BorderRadius.circular(radius),
                                  border: Border.all(
                                    color: currentIsSelected
                                        ? reminderColor
                                        : ThemeColors.getDividerColor(context),
                                    width: currentIsSelected
                                        ? (0.95 * scale).clamp(0.75, 1.35)
                                        : (0.48 * scale).clamp(0.4, 0.85),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: currentIsSelected
                                          ? reminderColor.withOpacity(0.22)
                                          : ThemeColors.getShadowColor(
                                              context,
                                            ).withOpacity(isDark ? 0.5 : 1),
                                      blurRadius: currentIsSelected
                                          ? 2.5 * scale
                                          : 1.2 * scale,
                                      offset: Offset(
                                        0,
                                        currentIsSelected
                                            ? 1.1 * scale
                                            : 0.6 * scale,
                                      ),
                                    ),
                                  ],
                                ),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Positioned.fill(
                                      child: Padding(
                                        padding: EdgeInsets.fromLTRB(
                                          padH,
                                          padTop,
                                          padH,
                                          padBottom,
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Container(
                                              padding: EdgeInsets.all(
                                                insetIconBox,
                                              ),
                                              decoration: BoxDecoration(
                                                color: currentIsSelected
                                                    ? reminderColor.withOpacity(
                                                        0.15,
                                                      )
                                                    : reminderColor.withOpacity(
                                                        0.1,
                                                      ),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      iconBoxRadius,
                                                    ),
                                              ),
                                              child: Icon(
                                                _getReminderIcon(reminderType),
                                                color: reminderColor,
                                                size: iconSize,
                                              ),
                                            ),
                                            SizedBox(height: gapIconText),
                                            Expanded(
                                              child: Center(
                                                child: Text(
                                                  reminderType.getLocalizedName(
                                                    isArabic,
                                                  ),
                                                  style: TextStyle(
                                                    fontSize: ts.scale(
                                                      fontSize,
                                                    ),
                                                    height: lineHeight,
                                                    fontWeight:
                                                        currentIsSelected
                                                        ? FontWeight.w700
                                                        : FontWeight.w600,
                                                    color: currentIsSelected
                                                        ? reminderColor
                                                        : ThemeColors.getTextPrimaryColor(
                                                            context,
                                                          ),
                                                  ),
                                                  textAlign: TextAlign.center,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  softWrap: true,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    if (currentIsSelected)
                                      PositionedDirectional(
                                        top: 1 * scale,
                                        end: 1 * scale,
                                        child: Container(
                                          width: badge,
                                          height: badge,
                                          decoration: BoxDecoration(
                                            color: reminderColor,
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: reminderColor
                                                    .withOpacity(0.28),
                                                blurRadius: 2 * scale,
                                                offset: Offset(0, 0.5 * scale),
                                              ),
                                            ],
                                          ),
                                          child: Icon(
                                            Icons.check_rounded,
                                            color: Colors.white,
                                            size: badgeIcon,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        });
                      },
                    );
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
