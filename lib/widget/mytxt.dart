import 'package:flutter/material.dart';
import 'package:list_todo/utils/theme_colors.dart';

class MyTxt extends StatelessWidget {
  const MyTxt({
    super.key,
    required this.text,
    this.size,
    this.fontWeight,
    this.color,
  });
  final String text;
  final double? size;
  final FontWeight? fontWeight;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? ThemeColors.getTextPrimaryColor(context),
        fontSize: size,
        fontWeight: fontWeight ?? FontWeight.bold,
      ),
    );
  }
}
