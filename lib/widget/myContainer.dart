import 'package:flutter/material.dart';
import 'package:list_todo/utils/theme_colors.dart';

class MyContainer extends StatelessWidget {
  const MyContainer({super.key, this.child, this.color, required this.height});
  final Widget? child;
  final Color? color;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: color,
        boxShadow: [
          BoxShadow(
            color: ThemeColors.getShadowColor(context),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}
