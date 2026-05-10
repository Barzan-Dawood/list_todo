import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/utils/reminder_type.dart';
import 'package:list_todo/widget/helper.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  // تهيئة خدمة الإشعارات
  Future<void> initialize() async {
    try {
      tz.initializeTimeZones();

      const AndroidInitializationSettings androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');

      const DarwinInitializationSettings iosSettings =
          DarwinInitializationSettings(
            requestAlertPermission: true,
            requestBadgePermission: true,
            requestSoundPermission: true,
          );

      const InitializationSettings settings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      final bool? initialized = await _notifications.initialize(
        settings,
        onDidReceiveNotificationResponse: _onNotificationTapped,
      );

      if (initialized == true) {
        debugPrint('Notification service initialized successfully');
        await _requestPermissions();
      } else {
        debugPrint('Failed to initialize notification service');
      }
    } catch (e) {
      debugPrint('Error initializing notification service: $e');
      rethrow;
    }
  }

  // طلب أذونات الإشعارات
  Future<void> _requestPermissions() async {
    try {
      // طلب أذونات Android
      final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
          _notifications
              .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin
              >();

      if (androidImplementation != null) {
        final bool? granted = await androidImplementation
            .requestNotificationsPermission();
        debugPrint('Android notification permission granted: $granted');
      }

      // طلب أذونات iOS
      final IOSFlutterLocalNotificationsPlugin? iosImplementation =
          _notifications
              .resolvePlatformSpecificImplementation<
                IOSFlutterLocalNotificationsPlugin
              >();

      if (iosImplementation != null) {
        final bool? granted = await iosImplementation.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        debugPrint('iOS notification permission granted: $granted');
      }
    } catch (e) {
      debugPrint('Error requesting notification permissions: $e');
    }
  }

  // معالجة النقر على الإشعار
  void _onNotificationTapped(NotificationResponse response) {
    debugPrint('Notification tapped: ${response.payload}');
  }

  // جدولة تذكير للمهمة
  Future<void> scheduleTaskReminder(TaskModels task) async {
    if (!task.hasReminder || task.reminderType == ReminderType.none) {
      debugPrint('No reminder needed for task: ${task.title}');
      return;
    }

    try {
      final reminderTime = _calculateReminderTime(task);
      if (reminderTime == null) {
        debugPrint('Could not calculate reminder time for task: ${task.title}');
        return;
      }

      // التحقق من أن وقت التنبيه في المستقبل
      final now = tz.TZDateTime.now(tz.local);
      if (reminderTime.isBefore(now)) {
        debugPrint('Reminder time is in the past for task: ${task.title}');
        return;
      }

      await cancelTaskReminders(task);

      final notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          'task_reminders',
          'تذكيرات المهام',
          channelDescription: 'إشعارات تذكير المهام',
          importance: Importance.high,
          priority: Priority.high,
          color: task.category.color,
          icon: '@mipmap/ic_launcher',
          enableVibration: true,
          playSound: true,
          channelShowBadge: true,
          enableLights: true,
          ledColor: task.category.color,
          ledOnMs: 1000,
          ledOffMs: 500,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
          sound: 'default',
        ),
      );

      await _notifications.zonedSchedule(
        _getNotificationId(task),
        'تذكير: ${task.title}',
        _getNotificationBody(task),
        reminderTime,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: task.id.toString(),
      );

      debugPrint(
        'Reminder scheduled for task: ${task.title} at ${reminderTime.toString()}',
      );
    } catch (e) {
      debugPrint('Error scheduling reminder for task ${task.title}: $e');
    }
  }

  // حساب وقت التذكير
  tz.TZDateTime? _calculateReminderTime(TaskModels task) {
    try {
      final taskDateTime = _parseTaskDateTime(task);
      if (taskDateTime == null) return null;

      switch (task.reminderType) {
        case ReminderType.none:
          return null;
        case ReminderType.onTime:
          return tz.TZDateTime.from(taskDateTime, tz.local);
        case ReminderType.fiveMinutes:
          return tz.TZDateTime.from(
            taskDateTime.subtract(const Duration(minutes: 5)),
            tz.local,
          );
        case ReminderType.fifteenMinutes:
          return tz.TZDateTime.from(
            taskDateTime.subtract(const Duration(minutes: 15)),
            tz.local,
          );
        case ReminderType.thirtyMinutes:
          return tz.TZDateTime.from(
            taskDateTime.subtract(const Duration(minutes: 30)),
            tz.local,
          );
        case ReminderType.oneHour:
          return tz.TZDateTime.from(
            taskDateTime.subtract(const Duration(hours: 1)),
            tz.local,
          );
        case ReminderType.twoHours:
          return tz.TZDateTime.from(
            taskDateTime.subtract(const Duration(hours: 2)),
            tz.local,
          );
        case ReminderType.oneDay:
          return tz.TZDateTime.from(
            taskDateTime.subtract(const Duration(days: 1)),
            tz.local,
          );
        case ReminderType.custom:
          return tz.TZDateTime.from(
            taskDateTime.subtract(const Duration(minutes: 15)),
            tz.local,
          );
      }
    } catch (e) {
      debugPrint('Error calculating reminder time: $e');
      return null;
    }
  }

  // تحليل تاريخ ووقت المهمة
  DateTime? _parseTaskDateTime(TaskModels task) {
    try {
      final taskDate = Helpers.tryParseTaskDate(task.date);
      if (taskDate == null) {
        debugPrint('Could not parse task date: ${task.date}');
        return null;
      }
      final taskTime = _parseTimeString(task.time);

      return DateTime(
        taskDate.year,
        taskDate.month,
        taskDate.day,
        taskTime.hour,
        taskTime.minute,
      );
    } catch (e) {
      debugPrint('Error parsing task date time: $e');
      return null;
    }
  }

  // تحليل وقت المهمة (تنسيق jm المحلي، مثال 10:50 م)
  TimeOfDay _parseTimeString(String timeString) {
    return Helpers.tryParseTaskTime(timeString) ?? TimeOfDay.now();
  }

  // الحصول على معرف الإشعار الفريد
  int _getNotificationId(TaskModels task) {
    final id = task.id;
    if (id != null) return id.hashCode;
    return Object.hash(task.title, task.date, task.time);
  }

  // الحصول على نص الإشعار
  String _getNotificationBody(TaskModels task) {
    return 'موعد المهمة: ${task.time}\nالتاريخ: ${task.date}';
  }

  // إلغاء تذكيرات المهمة
  Future<void> cancelTaskReminders(TaskModels task) async {
    try {
      await _notifications.cancel(_getNotificationId(task));
      debugPrint('Cancelled reminders for task: ${task.title}');
    } catch (e) {
      debugPrint('Error cancelling reminders for task ${task.title}: $e');
    }
  }

  // إلغاء جميع التذكيرات
  Future<void> cancelAllReminders() async {
    try {
      await _notifications.cancelAll();
      debugPrint('All reminders cancelled successfully');
    } catch (e) {
      debugPrint('Error cancelling all reminders: $e');
    }
  }

  // عرض إشعار فوري (للاختبار)
  Future<void> showTestNotification() async {
    try {
      const AndroidNotificationDetails androidDetails =
          AndroidNotificationDetails(
            'test_channel',
            'Test Notifications',
            channelDescription: 'Test notification channel',
            importance: Importance.high,
            priority: Priority.high,
            enableVibration: true,
            playSound: true,
          );

      const NotificationDetails details = NotificationDetails(
        android: androidDetails,
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      );

      await _notifications.show(
        999,
        'Test Notification',
        'This is a test notification from Todo App',
        details,
      );

      debugPrint('Test notification shown successfully');
    } catch (e) {
      debugPrint('Error showing test notification: $e');
      rethrow;
    }
  }

  // التحقق من حالة خدمة الإشعارات
  Future<bool> isNotificationServiceEnabled() async {
    try {
      final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
          _notifications
              .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin
              >();

      if (androidImplementation != null) {
        final bool? isEnabled = await androidImplementation
            .areNotificationsEnabled();
        return isEnabled ?? false;
      }
      return false;
    } catch (e) {
      debugPrint('Error checking notification service status: $e');
      return false;
    }
  }
}
