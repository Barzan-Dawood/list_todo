import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:list_todo/data_models/models/model.dart';
import 'package:list_todo/controllers/date_controller.dart';
import 'package:list_todo/controllers/task_controller.dart';

class Helpers {
  Helpers._();

  // Cache for date parsing to avoid repeated computations
  static final Map<String, DateTime> _dateCache = {};
  static final Map<String, DateFormat> _dateFormatCache = {};

  // Get date format with current locale and fallback to English
  static DateFormat getDateFormat() {
    try {
      final locale = Get.locale?.languageCode ?? 'en';
      if (!_dateFormatCache.containsKey(locale)) {
        _dateFormatCache[locale] = DateFormat.yMMMd(locale);
      }
      return _dateFormatCache[locale]!;
    } catch (e) {
      // Fallback to English if locale fails
      if (!_dateFormatCache.containsKey('en')) {
        _dateFormatCache['en'] = DateFormat.yMMMd('en');
      }
      return _dateFormatCache['en']!;
    }
  }

  // Get time format with current locale and fallback to English
  static DateFormat getTimeFormat() {
    try {
      final locale = Get.locale?.languageCode ?? 'en';
      return DateFormat.jm(locale);
    } catch (e) {
      // Fallback to English if locale fails
      return DateFormat.jm('en');
    }
  }

  static String timeToString(TimeOfDay time) {
    try {
      return getTimeFormat().format(
        DateTime(
          2024, // Use a fixed year to avoid date issues
          1, // Use January 1st as base date
          1, // This ensures consistent time formatting
          time.hour,
          time.minute,
        ),
      );
    } catch (e) {
      return "12:00 PM";
    }
  }

  // Format date using current locale with error handling
  static String formatDate(DateTime date) {
    try {
      return getDateFormat().format(date);
    } catch (e) {
      // Fallback to simple date format if formatting fails
      return "${date.day}/${date.month}/${date.year}";
    }
  }

  static void selectDate(
    BuildContext context,
    DateController dateController,
  ) async {
    DateTime? pickDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2090),
    );

    if (pickDate != null) {
      dateController.updateDate(pickDate);
      // Update task filtering after date change
      try {
        final taskController = Get.find<TaskController>();
        taskController.onDateChanged(pickDate);
        // Force UI update
        taskController.update();
      } catch (e) {
        // TaskController might not be available
      }
    }
  }

  static final RegExp _hasArabicScript = RegExp(r'[\u0600-\u06FF]');

  static const Map<String, int> _arMonthNames = {
    'يناير': 1,
    'فبراير': 2,
    'مارس': 3,
    'أبريل': 4,
    'ابريل': 4,
    'مايو': 5,
    'يونيو': 6,
    'يوليو': 7,
    'أغسطس': 8,
    'اغسطس': 8,
    'سبتمبر': 9,
    'أكتوبر': 10,
    'اكتوبر': 10,
    'نوفمبر': 11,
    'ديسمبر': 12,
  };

  static const Map<String, int> _enMonthNames = {
    'january': 1,
    'jan': 1,
    'february': 2,
    'feb': 2,
    'march': 3,
    'mar': 3,
    'april': 4,
    'apr': 4,
    'may': 5,
    'june': 6,
    'jun': 6,
    'july': 7,
    'jul': 7,
    'august': 8,
    'aug': 8,
    'september': 9,
    'sep': 9,
    'sept': 9,
    'october': 10,
    'oct': 10,
    'november': 11,
    'nov': 11,
    'december': 12,
    'dec': 12,
  };

  /// Eastern Arabic / Persian digits → Western ASCII (parsing expects Latin digits).
  static String normalizeDigitsForParse(String s) {
    final buf = StringBuffer();
    for (final r in s.runes) {
      final ch = String.fromCharCode(r);
      switch (ch) {
        case '٠':
          buf.write('0');
          break;
        case '١':
          buf.write('1');
          break;
        case '٢':
          buf.write('2');
          break;
        case '٣':
          buf.write('3');
          break;
        case '٤':
          buf.write('4');
          break;
        case '٥':
          buf.write('5');
          break;
        case '٦':
          buf.write('6');
          break;
        case '٧':
          buf.write('7');
          break;
        case '٨':
          buf.write('8');
          break;
        case '٩':
          buf.write('9');
          break;
        case '۰':
          buf.write('0');
          break;
        case '۱':
          buf.write('1');
          break;
        case '۲':
          buf.write('2');
          break;
        case '۳':
          buf.write('3');
          break;
        case '۴':
          buf.write('4');
          break;
        case '۵':
          buf.write('5');
          break;
        case '۶':
          buf.write('6');
          break;
        case '۷':
          buf.write('7');
          break;
        case '۸':
          buf.write('8');
          break;
        case '۹':
          buf.write('9');
          break;
        default:
          buf.write(ch);
      }
    }
    return buf.toString();
  }

  static DateTime? _tryParseWithLocaleCodes(String input, List<String> codes) {
    final value = input.trim();
    final startsWithDigit = RegExp(r'^\d').hasMatch(value);
    final startsWithMonthName =
        RegExp(r'^[A-Za-z\u0600-\u06FF]').hasMatch(value);

    for (final code in codes) {
      // Try locale default format first (works for most saved values).
      try {
        return DateFormat.yMMMd(code).parse(value);
      } catch (_) {}

      if (startsWithDigit) {
        // Day-first forms: "10 May 2026", "10 مايو 2026".
        try {
          return DateFormat('d MMM y', code).parse(value);
        } catch (_) {}
        try {
          return DateFormat('d MMMM y', code).parse(value);
        } catch (_) {}
      }

      if (startsWithMonthName) {
        // Month-first forms: "May 10, 2026", "May 10 2026".
        try {
          return DateFormat('MMM d, y', code).parse(value);
        } catch (_) {}
        try {
          return DateFormat('MMMM d, y', code).parse(value);
        } catch (_) {}
        try {
          return DateFormat('MMM d y', code).parse(value);
        } catch (_) {}
        try {
          return DateFormat('MMMM d y', code).parse(value);
        } catch (_) {}
      }
    }
    return null;
  }

  /// "10 مايو 2026" / "May 10, 2026" style when [DateFormat] strict output differs.
  static DateTime? _parseManualDayMonthNameYear(String input) {
    var s = input.trim().replaceAll(RegExp(r'[،,]'), ' ');
    s = s.replaceAll(RegExp(r'\s+'), ' ');
    final re = RegExp(r'^(\d+)\s+(\S+)\s+(\d+)$');
    final m = re.firstMatch(s);
    if (m == null) return null;
    final day = int.tryParse(m.group(1)!);
    final monthRaw = m.group(2)!;
    final year = int.tryParse(m.group(3)!);
    if (day == null || year == null) return null;

    final monthAr = _arMonthNames[monthRaw];
    if (monthAr != null) {
      return DateTime(year, monthAr, day);
    }
    final monthEn = _enMonthNames[monthRaw.toLowerCase()];
    if (monthEn != null) {
      return DateTime(year, monthEn, day);
    }
    return null;
  }

  /// Parses [task.date]: any locale used when saving, ISO 8601, or d Month y.
  /// Never throws; returns null only when no strategy matches.
  static DateTime? tryParseTaskDate(String dateTxt) {
    try {
      if (dateTxt.isEmpty) return null;

      var input = normalizeDigitsForParse(dateTxt.trim());
      input = input.replaceAll('\u060C', ',');

      final codes = <String>[];
      void add(String c) {
        if (!codes.contains(c)) codes.add(c);
      }

      final hasArabic = _hasArabicScript.hasMatch(input);
      final current = Get.locale?.languageCode ?? 'en';
      if (hasArabic) {
        // Arabic text should prefer Arabic parser first.
        add('ar');
        add('en');
      } else {
        // Latin month/day text should prefer English parser first.
        add('en');
        if (current != 'ar') add(current);
      }

      final parsed = _tryParseWithLocaleCodes(input, codes);
      if (parsed != null) return parsed;

      try {
        return DateTime.parse(input);
      } catch (_) {}

      return _parseManualDayMonthNameYear(input);
    } catch (_) {
      return null;
    }
  }

  /// Parses [task.time] from [timeToString] (`DateFormat.jm`) or plain `H:mm`.
  static TimeOfDay? tryParseTaskTime(String timeTxt) {
    try {
      if (timeTxt.isEmpty) return null;

      var input = normalizeDigitsForParse(timeTxt.trim());

      final codes = <String>[];
      void add(String c) {
        if (!codes.contains(c)) codes.add(c);
      }
      final hasArabic = _hasArabicScript.hasMatch(input);
      final current = Get.locale?.languageCode ?? 'en';
      if (hasArabic) {
        add('ar');
        add('en');
      } else {
        add('en');
        if (current != 'ar') add(current);
      }

      // Accept all common whitespace variants before AM/PM.
      final candidates = <String>[];
      void addCandidate(String value) {
        if (!candidates.contains(value)) candidates.add(value);
      }

      addCandidate(input);
      addCandidate(input.replaceAll('\u202f', ' '));
      addCandidate(input.replaceAll('\u00a0', ' '));
      addCandidate(
        input.replaceAll('\u202f', ' ').replaceAll('\u00a0', ' '),
      );
      addCandidate(input.replaceAll(' ', '\u202f'));
      addCandidate(input.replaceAll(RegExp(r'\s+'), ' ').trim());

      for (final code in codes) {
        final formatter = DateFormat.jm(code);
        for (final candidate in candidates) {
          try {
            final dt = formatter.parse(candidate);
            return TimeOfDay(hour: dt.hour, minute: dt.minute);
          } catch (_) {}
        }
      }

      final numeric = input.replaceAll(RegExp(r'[^\d:]'), '');
      final parts = numeric.split(':');
      if (parts.length >= 2) {
        final h = int.tryParse(parts[0]);
        final m = int.tryParse(parts[1]);
        if (h != null &&
            m != null &&
            h >= 0 &&
            h < 24 &&
            m >= 0 &&
            m < 60) {
          return TimeOfDay(hour: h, minute: m);
        }
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  // Optimized date parsing with caching and error handling
  static DateTime _txtToDateTime(String dateTxt) {
    if (_dateCache.containsKey(dateTxt)) {
      return _dateCache[dateTxt]!;
    }

    final parsed = tryParseTaskDate(dateTxt);
    if (parsed != null) {
      _dateCache[dateTxt] = parsed;
      return parsed;
    }

    final now = DateTime.now();
    _dateCache[dateTxt] = now;
    return now;
  }

  // Optimized date comparison without string parsing overhead
  static bool isGoTaskFromSelectedDate(TaskModels task, DateTime selectDate) {
    final DateTime myTaskDate = _txtToDateTime(task.date);
    return myTaskDate.year == selectDate.year &&
        myTaskDate.month == selectDate.month &&
        myTaskDate.day == selectDate.day;
  }

  // Clear cache when needed (call this when tasks are updated or locale changes)
  static void clearDateCache() {
    _dateCache.clear();
    _dateFormatCache.clear();
  }
}
