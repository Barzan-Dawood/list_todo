import 'package:get/get.dart';

enum ReminderType {
  none,
  onTime,
  fiveMinutes,
  fifteenMinutes,
  thirtyMinutes,
  oneHour,
  twoHours,
  oneDay,
  custom,
}

extension ReminderTypeExtension on ReminderType {
  String get displayName {
    switch (this) {
      case ReminderType.none:
        return 'بدون تذكير';
      case ReminderType.onTime:
        return 'في الموعد';
      case ReminderType.fiveMinutes:
        return 'قبل 5 دقائق';
      case ReminderType.fifteenMinutes:
        return 'قبل 15 دقيقة';
      case ReminderType.thirtyMinutes:
        return 'قبل 30 دقيقة';
      case ReminderType.oneHour:
        return 'قبل ساعة';
      case ReminderType.twoHours:
        return 'قبل ساعتين';
      case ReminderType.oneDay:
        return 'قبل يوم';
      case ReminderType.custom:
        return 'مخصص';
    }
  }

  String get englishDisplayName {
    switch (this) {
      case ReminderType.none:
        return 'No Reminder';
      case ReminderType.onTime:
        return 'On Time';
      case ReminderType.fiveMinutes:
        return '5 Minutes Before';
      case ReminderType.fifteenMinutes:
        return '15 Minutes Before';
      case ReminderType.thirtyMinutes:
        return '30 Minutes Before';
      case ReminderType.oneHour:
        return '1 Hour Before';
      case ReminderType.twoHours:
        return '2 Hours Before';
      case ReminderType.oneDay:
        return '1 Day Before';
      case ReminderType.custom:
        return 'Custom';
    }
  }

  Duration? get duration {
    switch (this) {
      case ReminderType.none:
      case ReminderType.onTime:
      case ReminderType.custom:
        return null;
      case ReminderType.fiveMinutes:
        return const Duration(minutes: 5);
      case ReminderType.fifteenMinutes:
        return const Duration(minutes: 15);
      case ReminderType.thirtyMinutes:
        return const Duration(minutes: 30);
      case ReminderType.oneHour:
        return const Duration(hours: 1);
      case ReminderType.twoHours:
        return const Duration(hours: 2);
      case ReminderType.oneDay:
        return const Duration(days: 1);
    }
  }

  String getLocalizedName(bool isArabic) {
    switch (this) {
      case ReminderType.none:
        return "No Reminder".tr;
      case ReminderType.onTime:
        return "On Time".tr;
      case ReminderType.fiveMinutes:
        return "5 Minutes Before".tr;
      case ReminderType.fifteenMinutes:
        return "15 Minutes Before".tr;
      case ReminderType.thirtyMinutes:
        return "30 Minutes Before".tr;
      case ReminderType.oneHour:
        return "1 Hour Before".tr;
      case ReminderType.twoHours:
        return "2 Hours Before".tr;
      case ReminderType.oneDay:
        return "1 Day Before".tr;
      case ReminderType.custom:
        return "Custom".tr;
    }
  }
}
