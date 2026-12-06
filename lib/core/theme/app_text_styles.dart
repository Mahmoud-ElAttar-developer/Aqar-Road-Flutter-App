import 'dart:ui';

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
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoBold,
    fontSize: fontSize ?? 24,
    color: color ?? AppColors.colorTextBtn1,
    fontWeight: fontWeight ?? AppFontWeight.bold,
    height: height ?? 40.8,
  );

  static TextStyle cairoFont16WhiteBoldW700({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoBold,
    fontSize: fontSize ?? 16,
    color: color ?? AppColors.colorTextBtn1,
    fontWeight: fontWeight ?? AppFontWeight.bold,
    height: height ?? 25.5,
  );

  static TextStyle cairoFont16BlueBoldW700({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoBold,
    fontSize: fontSize ?? 16,
    color: color ?? AppColors.darkBlueHover,
    fontWeight: fontWeight ?? AppFontWeight.bold,
    height: height ?? 24,
  );

  static TextStyle tajwalFont20BlueBoldW700({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.tajwalBold,
    fontSize: fontSize ?? 20,
    color: color ?? AppColors.darkBlueHover,
    fontWeight: fontWeight ?? AppFontWeight.bold,
    height: height ?? 32,
  );

  static TextStyle cairoFont14SecondaryMediumW500({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoMedium,
    fontSize: fontSize ?? 14,
    color: color ?? AppColors.colorTextSecondary,
    fontWeight: fontWeight ?? AppFontWeight.medium,
    height: height ?? 22.75,
  );

  static TextStyle cairoFont14PrimaryRegularW400({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoRegular,
    fontSize: fontSize ?? 14,
    color: color ?? AppColors.colorTextPrimary,
    fontWeight: fontWeight ?? AppFontWeight.regular,
    height: height ?? 15,
  );

  static TextStyle cairoFont10SecondaryMediumW500({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoMedium,
    fontSize: fontSize ?? 10,
    color: color ?? AppColors.colorTextSecondary,
    fontWeight: fontWeight ?? AppFontWeight.medium,
    height: height ?? double.infinity,
  );

  static TextStyle cairoFont14TxtBtn1SemiBoldW600({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoSemiBold,
    fontSize: fontSize ?? 14,
    color: color ?? AppColors.colorTextBtn1,
    fontWeight: fontWeight ?? AppFontWeight.semiBold,
    height: height ?? 15,
    letterSpacing: 0.5,
  );

  static TextStyle cairoFont12DarkBlueHoverSemiBoldW600({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoSemiBold,
    fontSize: fontSize ?? 12,
    color: color ?? AppColors.darkBlueHover,
    fontWeight: fontWeight ?? AppFontWeight.semiBold,
    height: height ?? double.infinity,
  );

  static TextStyle cairoFont12DarkBlueHoverExtraBoldW800({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoExtraBold,
    fontSize: fontSize ?? 12,
    color: color ?? AppColors.darkBlueHover,
    fontWeight: fontWeight ?? AppFontWeight.extraBold,
    height: height ?? double.infinity,
  );

  static TextStyle cairoFont12DarkGoldHoverSemiBoldW600({
    String? fontFamily,
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? height,
  }) => TextStyle(
    fontFamily: fontFamily ?? AppFontFamily.cairoSemiBold,
    fontSize: fontSize ?? 12,
    color: color ?? AppColors.darkGoldHover,
    fontWeight: fontWeight ?? AppFontWeight.semiBold,
    height: height ?? double.infinity,
  );
}
