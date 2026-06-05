import 'package:flutter/material.dart';

Widget customText({
  String? text,
  String? fontFamily,
  TextStyle? style,
  Color? color,
  double? fontSize,
  FontWeight? fontWeight,
  FontStyle? fontStyle,
  TextDecoration? txtDecoration,
  TextOverflow? overFlow,
  TextAlign? textAlign,
  Color? decorationColor,
  double? letterSpacing,
  TextDirection? textDirection,
  int? maxLines,
  double? height,
  double? decorationThickness,
}) {
  return Text(
    text ?? '',
    textAlign: textAlign,
    textDirection: textDirection,
    maxLines: maxLines,
    overflow: overFlow,
    style: TextStyle(
      fontFamily: "Poppins",
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight, // Ensure the weight is respected
      fontStyle: fontStyle,
      decoration: txtDecoration,
      decorationColor: decorationColor,
      decorationThickness: decorationThickness!=null ? decorationThickness : 1.0,
      letterSpacing: letterSpacing,
      height: height,
    ),
  );
}
