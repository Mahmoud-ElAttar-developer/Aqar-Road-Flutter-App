import 'dart:ui' show FontWeight, Color;
import 'package:flutter/painting.dart'; 

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_font_family.dart';
import 'package:real_estate_app/core/theme/app_font_weight.dart';

class AppTextStyles {
  static TextStyle cairoFont24WhiteBoldW700({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoBold,
    fontSize: fontSize?.sp ?? 24.sp,
    color: color ?? AppColors.colorTextBtn1,
    fontWeight: fontWeight ?? AppFontWeight.bold,
    height: height ?? 40.8 / 24,
    letterSpacing: letterSpacing?.sp ?? 0,
  );

  static TextStyle cairoFont16WhiteBoldW700({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoBold,
    fontSize: fontSize?.sp ?? 16.sp,
    color: color ?? AppColors.colorTextBtn1,
    fontWeight: fontWeight ?? AppFontWeight.bold,
    height: height ?? 25.5 / 16,
    letterSpacing: letterSpacing?.sp ?? 0,
  );

  static TextStyle cairoFont16BlueBoldW700({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoBold,
    fontSize: fontSize?.sp ?? 16.sp,
    color: color ?? AppColors.darkBlueHover,
    fontWeight: fontWeight ?? AppFontWeight.bold,
    height: height ?? 24 / 16,
    letterSpacing: letterSpacing?.sp ?? 0,
  );

  static TextStyle tajwalFont20BlueBoldW700({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.tajwalBold,
    fontSize: fontSize?.sp ?? 20.sp,
    color: color ?? AppColors.darkBlueHover,
    fontWeight: fontWeight ?? AppFontWeight.bold,
    height: height ?? 32 / 20,
    letterSpacing: letterSpacing?.sp ?? 0,
  );

  static TextStyle cairoFont14SecondaryMediumW500({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoMedium,
    fontSize: fontSize?.sp ?? 14.sp,
    color: color ?? AppColors.colorTextSecondary,
    fontWeight: fontWeight ?? AppFontWeight.medium,
    height: height ?? 22.75 / 14,
    letterSpacing: letterSpacing?.sp ?? 0,
  );

  static TextStyle cairoFont14PrimaryRegularW400({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoRegular,
    fontSize: fontSize?.sp ?? 14.sp,
    color: color ?? AppColors.colorTextPrimary,
    fontWeight: fontWeight ?? AppFontWeight.regular,
    height: height ?? 15 / 14,
    letterSpacing: letterSpacing?.sp ?? 0,
  );

  static TextStyle cairoFont10SecondaryMediumW500({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoMedium,
    fontSize: fontSize?.sp ?? 10.sp,
    color: color ?? AppColors.colorTextSecondary,
    fontWeight: fontWeight ?? AppFontWeight.medium,
    height: height ?? 1.0,
    letterSpacing: letterSpacing?.sp ?? 0,
  );

  static TextStyle cairoFont14TxtBtn1SemiBoldW600({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoSemiBold,
    fontSize: fontSize?.sp ?? 14.sp,
    color: color ?? AppColors.colorTextBtn1,
    fontWeight: fontWeight ?? AppFontWeight.semiBold,
    height: height ?? 15 / 14,
    letterSpacing: letterSpacing?.sp ?? 0.5.sp,
  );

  static TextStyle cairoFont12DarkBlueHoverSemiBoldW600({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoSemiBold,
    fontSize: fontSize?.sp ?? 12.sp,
    color: color ?? AppColors.darkBlueHover,
    fontWeight: fontWeight ?? AppFontWeight.semiBold,
    height: height ?? 1.0,
    letterSpacing: letterSpacing?.sp ?? 0,
  );

  static TextStyle cairoFont12DarkBlueHoverExtraBoldW800({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoExtraBold,
    fontSize: fontSize?.sp ?? 12.sp,
    color: color ?? AppColors.darkBlueHover,
    fontWeight: fontWeight ?? AppFontWeight.extraBold,
    height: height ?? 1.0,
    letterSpacing: letterSpacing?.sp ?? 0,
  );

  static TextStyle cairoFont12DarkGoldHoverSemiBoldW600({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoSemiBold,
    fontSize: fontSize?.sp ?? 12.sp,
    color: color ?? AppColors.darkGoldHover,
    fontWeight: fontWeight ?? AppFontWeight.semiBold,
    height: height ?? 1.0,
    letterSpacing: letterSpacing?.sp ?? 0,
  );
}
