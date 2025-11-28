import 'package:flutter/material.dart';

import '../theming/color_manager.dart';
import '../theming/text_style_manager.dart';

class AppTextButton extends StatelessWidget {
  final String buttonText;
  final double? width;
  final double? height;
  final void Function()? onTap;
  final TextStyle? textStyle;
  final Color? backgroundColor;
  final double? borderRadius;
  final BorderSide? borderSide;

  const AppTextButton({
    super.key,
    required this.buttonText,
    required this.onTap,
    this.textStyle,
    this.backgroundColor,
    this.borderRadius,
    this.borderSide,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        minimumSize: Size(width!, height!),
        backgroundColor: backgroundColor ?? ColorsManager.mainBlue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 0),
        ),
        side: borderSide,
      ),
      child: Text(
        buttonText,
        style: textStyle ?? TextStylesManager.font18WhiteMedium,
      ),
    );
  }
}
