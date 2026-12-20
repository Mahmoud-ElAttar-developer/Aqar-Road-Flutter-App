import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';

/// Shared loading animation widget for the Add Property feature.
class AddPropertyLoading extends StatelessWidget {
  const AddPropertyLoading({
    super.key,
    this.size,
    this.color = AppColors.normalGold,
  });

  final double? size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return LoadingAnimationWidget.beat(
      color: color,
      size: size ?? 36.r,
    );
  }
}
