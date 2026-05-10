// ignore_for_file: unused_local_variable
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:list_todo/controllers/date_controller.dart';
import 'package:list_todo/controllers/time_controller.dart';
import 'package:list_todo/language/lang_controller.dart';
import 'package:list_todo/utils/theme_colors.dart';
import 'package:list_todo/widget/helper.dart';
import 'package:list_todo/widget/my_text_filed.dart';

class SelectDateTime extends StatelessWidget {
  const SelectDateTime({super.key});

  @override
  Widget build(BuildContext context) {
    final dateController = Get.find<DateController>();
    final timeController = Get.find<TimeController>();
    final date = dateController.selectedDate;
    final time = timeController.selectedTime;
    return Row(
      children: [
        Expanded(
          child: GetBuilder<MyLangController>(
            builder: (langController) => MyTextFiled(
              title: 'Date'.tr,
              hintText: Helpers.formatDate(date),
              readOnly: true,
              compact: true,
              suffixIcon: IconButton(
                onPressed: () {
                  Helpers.selectDate(context, dateController);
                },
                icon: FaIcon(
                  FontAwesomeIcons.calendar,
                  color: ThemeColors.getPrimaryColor(context),
                  size: 13,
                ),
                padding: const EdgeInsets.all(4),
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              ),
              controller: null,
              maxlines: null,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GetBuilder<MyLangController>(
            builder: (langController) => MyTextFiled(
              title: 'Time'.tr,
              hintText: Helpers.timeToString(time),
              readOnly: true,
              compact: true,
              suffixIcon: IconButton(
                onPressed: () {
                  _selectTime(context, timeController);
                },
                icon: FaIcon(
                  FontAwesomeIcons.clock,
                  color: ThemeColors.getPrimaryColor(context),
                  size: 13,
                ),
                padding: const EdgeInsets.all(4),
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              ),
              controller: null,
              maxlines: null,
            ),
          ),
        ),
      ],
    );
  }

  void _selectTime(BuildContext context, TimeController timeController) async {
    TimeOfDay? picktime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picktime != null) {
      timeController.updateTime(picktime);
    }
  }
}
