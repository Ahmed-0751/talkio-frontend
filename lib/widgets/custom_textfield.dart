import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/utils/color_constant.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.readOnly = false,
    this.enabled = true,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.focusNode,
    this.prefixIcon,
    this.suffixIcon,
    this.fillColor,
    this.textStyle,
    this.hintStyle,
    this.contentPadding,
    this.autofocus = false,
    this.validator,
    this.inputFormatters,
    this.height,
    this.width,
    this.borderRadius,

    // ✅ New border color attributes
    this.borderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
  });

  final TextEditingController? controller;

  final String? hintText;
  final String? labelText;

  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  final bool obscureText;
  final bool readOnly;
  final bool enabled;
  final bool autofocus;

  final int maxLines;
  final int? minLines;
  final int? maxLength;

  final FocusNode? focusNode;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final Color? fillColor;

  final TextStyle? textStyle;
  final TextStyle? hintStyle;

  final EdgeInsetsGeometry? contentPadding;

  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;

  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;

  final double? height;
  final double? width;
  final BorderRadius? borderRadius;

  // New border color attributes
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: height ?? 6.h,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        color: fillColor ?? secondaryColor.withValues(alpha: 0.1),
        borderRadius: borderRadius ?? BorderRadius.circular(14.sp),
      ),
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        obscureText: obscureText,
        readOnly: readOnly,
        enabled: enabled,
        autofocus: autofocus,
        maxLines: obscureText ? 1 : maxLines,
        minLines: minLines,
        maxLength: maxLength,
        style: textStyle,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        onFieldSubmitted: onSubmitted,
        onTap: onTap,
        validator: validator,
        decoration: InputDecoration(
          hintText: hintText,
          labelText: labelText,
          hintStyle: hintStyle,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          contentPadding:
          contentPadding ?? EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 1.6.h),

          // Border handling
          border: borderColor != null
              ? OutlineInputBorder(borderSide: BorderSide(color: borderColor!))
              : InputBorder.none,
          enabledBorder: borderColor != null
              ? OutlineInputBorder(borderSide: BorderSide(color: borderColor!))
              : InputBorder.none,
          focusedBorder: focusedBorderColor != null
              ? OutlineInputBorder(borderSide: BorderSide(color: focusedBorderColor!, width: 0.4.w), borderRadius: BorderRadius.circular(14.sp))
              : InputBorder.none,
          errorBorder: errorBorderColor != null
              ? OutlineInputBorder(borderSide: BorderSide(color: errorBorderColor!))
              : InputBorder.none,
          focusedErrorBorder: errorBorderColor != null
              ? OutlineInputBorder(borderSide: BorderSide(color: errorBorderColor!))
              : InputBorder.none,

          counterText: '',
        ),
      ),
    );
  }
}