// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';

BoxShadow containerShadow = BoxShadow(
  color: Colors.grey.withOpacity(0.5),
  blurRadius: 8,
  offset: const Offset(0, 2),
);

BoxDecoration common_dec({
  Color? color,
  Gradient? gradient,
  required double borderRadius,
  BoxShadow? boxShadow,
  final DecorationImage? image,
  required BuildContext context,
}) =>
    BoxDecoration(
      gradient: gradient,
      color: color ?? Colors.white,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: boxShadow != null ? [boxShadow] : [],
      image: image,
    );

BoxDecoration common_border_dec({
  Color? color,
  required double borderRadius,
  Color? borderColor,
  double? borderWidth,
  BoxShadow? boxShadow,
}) =>
    BoxDecoration(
      color: color ?? Colors.white,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: borderColor ?? Colors.transparent,
        width: borderWidth ?? 1,
      ),
      boxShadow: boxShadow != null ? [boxShadow] : [],
    );

ShapeBorder common_border_shape({
  required double borderRadius,
  Color? borderColor,
  double? borderWidth,
}) =>
    RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(borderRadius),
      side: BorderSide(
        color: borderColor ?? Colors.transparent,
        width: borderWidth ?? 1,
      ),
    );
