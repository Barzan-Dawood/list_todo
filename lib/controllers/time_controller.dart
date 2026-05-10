import 'package:flutter/material.dart';
import 'package:get/get.dart';

// GetX controller for managing selected time
class TimeController extends GetxController {
  final Rx<TimeOfDay> _selectedTime = TimeOfDay.now().obs;

  TimeOfDay get selectedTime => _selectedTime.value;

  void updateTime(TimeOfDay time) {
    _selectedTime.value = time;
  }

  // Reset to current time when needed
  void resetToCurrentTime() {
    _selectedTime.value = TimeOfDay.now();
  }
}
