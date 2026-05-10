import 'package:get/get.dart';

// GetX controller for managing selected date
class DateController extends GetxController {
  final Rx<DateTime> _selectedDate = DateTime.now().obs;

  DateTime get selectedDate => _selectedDate.value;

  void updateDate(DateTime date) {
    _selectedDate.value = date;
  }

  // Reset to current date when needed
  void resetToCurrentDate() {
    _selectedDate.value = DateTime.now();
  }
}
