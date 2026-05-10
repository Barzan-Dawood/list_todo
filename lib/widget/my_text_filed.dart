import 'package:flutter/material.dart';
import 'package:list_todo/utils/theme_colors.dart';

class MyTextFiled extends StatelessWidget {
  const MyTextFiled({
    super.key,
    required this.title,
    required this.hintText,
    required this.controller,
    required this.maxlines,
    this.suffixIcon,
    this.readOnly = false,
  });
  final String title;
  final String hintText;
  final int? maxlines;
  final Widget? suffixIcon;
  final bool readOnly;
  final TextEditingController? controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: ThemeColors.getTextPrimaryColor(context),
          ), // تصغير العنوان
        ),
        const SizedBox(height: 6), // تصغير المسافة
        TextField(
          maxLines: maxlines,
          readOnly: readOnly,
          controller: controller,
          style: const TextStyle(fontSize: 14), // تصغير حجم النص
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ), // تصغير padding
            filled: true,
            fillColor: ThemeColors.getInputBackgroundColor(context),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ThemeColors.getInputBorderColor(context),
              ),
            ), // تصغير border radius
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ThemeColors.getInputBorderColor(context),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: ThemeColors.getPrimaryColor(context),
                width: 2,
              ),
            ),
            hintText: hintText,
            hintStyle: TextStyle(
              fontSize: 13,
              color: ThemeColors.getTextTertiaryColor(context),
            ), // تصغير حجم النص التوضيحي
            suffixIcon: suffixIcon,
          ),
          onChanged: (val) {},
        ),
      ],
    );
  }
}
