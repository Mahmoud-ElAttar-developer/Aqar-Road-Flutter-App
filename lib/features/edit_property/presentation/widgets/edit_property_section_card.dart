import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class EditPropertySectionCard extends StatelessWidget {
  const EditPropertySectionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.expanded,
    required this.onToggle,
    this.child,
  });

  final String title;
  final IconData icon;
  final bool expanded;
  final VoidCallback onToggle;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: title,
      button: true,
      expanded: expanded,
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: const BorderSide(color: AppColors.lightGoldActive),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InkWell(
              onTap: onToggle,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.s16,
                  vertical: AppSpacing.v12,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36.r,
                      height: 36.r,
                      decoration: BoxDecoration(
                        color: AppColors.lightGoldHover,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        icon,
                        size: 20.r,
                        color: AppColors.normalBlue,
                      ),
                    ),
                    SizedBox(width: AppSpacing.s12),
                    Expanded(
                      child: Text(
                        title,
                        style:
                            AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                              fontSize: 15,
                              color: AppColors.normalBlue,
                            ),
                      ),
                    ),
                    SizedBox(width: AppSpacing.s8),
                    AnimatedRotation(
                      turns: expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 180),
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        size: 22.r,
                        color: AppColors.colorTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AnimatedCrossFade(
              crossFadeState: expanded
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
              duration: const Duration(milliseconds: 180),
              sizeCurve: Curves.easeInOut,
              firstChild: Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.s16,
                  0,
                  AppSpacing.s16,
                  AppSpacing.v16,
                ),
                child: child ?? const SizedBox.shrink(),
              ),
              secondChild: const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }
}

class EditFieldWithError extends StatelessWidget {
  const EditFieldWithError({
    super.key,
    this.fieldKey,
    this.error,
    required this.child,
  });

  final GlobalKey? fieldKey;
  final String? error;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(
      key: fieldKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          child,
          if (error != null)
            Padding(
              padding: EdgeInsetsDirectional.only(
                start: AppSpacing.s12,
                top: AppSpacing.v4,
              ),
              child: Text(
                error!,
                style: TextStyle(color: AppColors.redColor, fontSize: 12.sp),
              ),
            ),
        ],
      ),
    );
  }
}
