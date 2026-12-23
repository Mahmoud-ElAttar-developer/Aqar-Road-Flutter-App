import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class ShowAllApointmentsButton extends StatelessWidget {
  const ShowAllApointmentsButton({super.key, required this.onTap});

  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: AppColors.normalGold,
        ),
        width: 64.w,
        height: 21.h,
        alignment: Alignment.center,
        child: Text(
          l10n.showAll,
          style: AppTextStyles.cairoFont10SecondaryMediumW500(
            color: const Color(0xffffffff),
            height: 16 / 10,
          ),
        ),
      ),
    );
  }
}
