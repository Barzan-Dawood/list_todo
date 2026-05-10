import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/services/notification_service.dart';
import 'package:list_todo/utils/reminder_type.dart';

class ReminderController extends GetxController {
  static ReminderController get to => Get.find();

  final NotificationService _notificationService = NotificationService();

  // متغيرات قابلة للمراقبة
  final RxBool hasReminder = false.obs;
  final Rx<ReminderType> selectedReminderType = ReminderType.none.obs;

  /// آخر نوع تذكير اختاره المستخدم (يُستعاد عند إعادة تشغيل المفتاح بعد الإيقاف).
  ReminderType _lastChosenReminderType = ReminderType.onTime;

  @override
  void onInit() {
    super.onInit();
    _initializeNotificationService();
  }

  // تهيئة خدمة الإشعارات
  Future<void> _initializeNotificationService() async {
    try {
      await _notificationService.initialize();
      debugPrint('Notification service initialized successfully');
    } catch (e) {
      debugPrint('Error initializing notification service: $e');
    }
  }

  // تحديث حالة التذكير
  void updateReminderStatus(bool status) {
    if (!status) {
      if (selectedReminderType.value != ReminderType.none) {
        _lastChosenReminderType = selectedReminderType.value;
      }
      hasReminder.value = false;
      selectedReminderType.value = ReminderType.none;
      return;
    }
    hasReminder.value = true;
    if (selectedReminderType.value == ReminderType.none) {
      selectedReminderType.value = _lastChosenReminderType;
    }
  }

  // تحديث نوع التذكير
  void updateReminderType(ReminderType type) {
    selectedReminderType.value = type;
    if (type != ReminderType.none) {
      _lastChosenReminderType = type;
      hasReminder.value = true;
    }
  }

  // جدولة تذكير للمهمة
  Future<void> scheduleTaskReminder(TaskModels task) async {
    try {
      await _notificationService.scheduleTaskReminder(task);
      debugPrint('Task reminder scheduled successfully');
    } catch (e) {
      debugPrint('Error scheduling task reminder: $e');
    }
  }

  // إلغاء تذكير المهمة
  Future<void> cancelTaskReminder(TaskModels task) async {
    try {
      await _notificationService.cancelTaskReminders(task);
      debugPrint('Task reminder cancelled successfully');
    } catch (e) {
      debugPrint('Error cancelling task reminder: $e');
    }
  }

  // إلغاء جميع التذكيرات
  Future<void> cancelAllReminders() async {
    try {
      await _notificationService.cancelAllReminders();
      debugPrint('All reminders cancelled successfully');
    } catch (e) {
      debugPrint('Error cancelling all reminders: $e');
    }
  }

  // إعادة تعيين الإعدادات
  void resetSettings() {
    hasReminder.value = false;
    selectedReminderType.value = ReminderType.none;
    _lastChosenReminderType = ReminderType.onTime;
  }

  // الحصول على قائمة أنواع التذكيرات المتاحة
  List<ReminderType> get availableReminderTypes {
    return ReminderType.values
        .where(
          (type) =>
              type != ReminderType.custom &&
              type != ReminderType.none &&
              type != ReminderType.oneDay,
        )
        .toList();
  }

  // التحقق من صحة إعدادات التذكير
  bool get isReminderValid {
    if (!hasReminder.value) return true;
    return selectedReminderType.value != ReminderType.none;
  }
}
