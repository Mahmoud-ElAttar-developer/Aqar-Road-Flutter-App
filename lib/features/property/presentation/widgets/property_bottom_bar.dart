import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/auth_required_dialog.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class PropertyBottomBar extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onFavoritePressed;

  const PropertyBottomBar({
    super.key,
    required this.isFavorite,
    required this.onFavoritePressed,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.v8,
          AppSpacing.s16,
          AppSpacing.v12,
        ),
        child: Row(
          children: [
            Expanded(
              child: CustomPrimaryButton(
                text: l10n.bookViewingAppointment,
                // TODO: open the appointment booking screen
                onPressed: () async {
                  final canProceed = await AuthRequiredDialog.show(context);

                  if (!canProceed || !context.mounted) return;
                },
                backgroundColor: AppColors.normalGold,
                textColor: Colors.white,
                icon: Icons.calendar_today_outlined,
                height: 48.h,
                borderRadius: 12.r,
              ),
            ),
            SizedBox(width: AppSpacing.s12),
            Material(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.circular(12.r),
              child: InkWell(
                onTap: onFavoritePressed,
                borderRadius: BorderRadius.circular(12.r),
                child: SizedBox(
                  width: 48.w,
                  height: 48.h,
                  child: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? AppColors.redColor : AppColors.darkBlue,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
