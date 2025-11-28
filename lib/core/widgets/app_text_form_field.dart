import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theming/color_manager.dart';

class AppTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType inputType;
  final Icon? prefixIcon;
  final String hintText;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final String? Function(String?)? onSubmit;
  final bool? obscureText;
  final double? borderRadius;
  final Color? borderColor;
  final Color? focusBorderColor;
  final Color? hintTextColor;
  final Color? prefixIconColor;
  final Color? inputColor;
  final Color? fillColor;
  final double? contentPadding;
  final double? hintTextSize;

  const AppTextFormField({
    super.key,
     this.controller,
    required this.inputType,
    this.prefixIcon,
    required this.hintText,
    this.validator,
    this.onSubmit,
    this.suffixIcon,
    this.obscureText,
    this.borderRadius,
    this.borderColor,
    this.hintTextColor,
    this.prefixIconColor,
    this.inputColor,
    this.focusBorderColor,
    this.fillColor,
    this.contentPadding,
    this.hintTextSize,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      onFieldSubmitted: onSubmit,
      controller: controller,
      keyboardType: inputType,
      obscureText: obscureText ?? false,
      cursorColor: ColorsManager.mainBlue,
      style: const TextStyle(
        color: ColorsManager.originalBlack,
        fontSize: 18,
      ),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        suffixIcon: suffixIcon,
        suffixIconColor: ColorsManager.gray,
        prefixIcon: prefixIcon,
        prefixIconColor: WidgetStateColor.resolveWith((
          Set<WidgetState> states,
        ) {
          if (states.contains(WidgetState.focused)) {
            return prefixIconColor ?? ColorsManager.originalWhite;
          }
          if (states.contains(WidgetState.error)) {
            return Colors.red;
          }
          return prefixIconColor ?? ColorsManager.originalWhite;
        }),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 0),
          borderSide: BorderSide(
            width: 2,
            color: focusBorderColor ?? ColorsManager.mainBlue,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 0),
          borderSide: const BorderSide(
            color: Colors.red,
            style: BorderStyle.solid,
          ),
        ),
        filled: true,
        fillColor: fillColor ?? Colors.transparent,

        hintText: hintText,
        hintStyle: TextStyle(
          color: hintTextColor ?? ColorsManager.lightGray,
          fontSize: hintTextSize ?? 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 0),
          borderSide: BorderSide(
            color: borderColor ?? ColorsManager.originalWhite,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 0),
          borderSide: BorderSide(
            color: borderColor ?? ColorsManager.originalWhite,
          ),
        ),
      ),
    );
  }
}
