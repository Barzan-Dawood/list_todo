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
    this.compact = false,
  });
  final String title;
  final String hintText;
  final int? maxlines;
  final Widget? suffixIcon;
  final bool readOnly;
  final bool compact;
  final TextEditingController? controller;
  @override
  Widget build(BuildContext context) {
    final titleSize = compact ? 11.5 : 14.0;
    final titleGap = compact ? 3.0 : 6.0;
    final contentPadding = compact
        ? const EdgeInsets.symmetric(horizontal: 8, vertical: 6)
        : const EdgeInsets.symmetric(horizontal: 12, vertical: 10);
    final fieldFontSize = compact ? 12.0 : 14.0;
    final hintSize = compact ? 11.0 : 13.0;
    final radius = compact ? 8.0 : 10.0;
    final focusBorderWidth = compact ? 1.5 : 2.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: titleSize,
            color: ThemeColors.getTextPrimaryColor(context),
          ),
        ),
        SizedBox(height: titleGap),
        TextField(
          maxLines: maxlines,
          readOnly: readOnly,
          controller: controller,
          style: TextStyle(fontSize: fieldFontSize),
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          decoration: InputDecoration(
            contentPadding: contentPadding,
            isDense: compact,
            filled: true,
            fillColor: ThemeColors.getInputBackgroundColor(context),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(
                color: ThemeColors.getInputBorderColor(context),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(
                color: ThemeColors.getInputBorderColor(context),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(
                color: ThemeColors.getPrimaryColor(context),
                width: focusBorderWidth,
              ),
            ),
            hintText: hintText,
            hintStyle: TextStyle(
              fontSize: hintSize,
              color: ThemeColors.getTextTertiaryColor(context),
            ),
            suffixIcon: suffixIcon,
          ),
          onChanged: (val) {},
        ),
      ],
    );
  }
}
