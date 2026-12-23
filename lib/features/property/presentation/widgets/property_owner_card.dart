import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/auth_required_dialog.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/features/property/data/models/property_details_model.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class PropertyOwnerCard extends StatelessWidget {
  final PropertyDetailsModel property;

  const PropertyOwnerCard({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final months = [
      l10n.january,
      l10n.february,
      l10n.march,
      l10n.april,
      l10n.may,
      l10n.june,
      l10n.july,
      l10n.august,
      l10n.september,
      l10n.octoberMonth,
      l10n.november,
      l10n.december,
    ];

    final memberSince = property.ownerMemberSince;

    final avatarPlaceholder = Container(
      width: 72.w,
      height: 72.h,
      color: AppColors.lightGoldActive,
      child: const Icon(Icons.person),
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.s12),
      decoration: BoxDecoration(
        color: AppColors.lightGoldHover,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.normalGold),
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: property.ownerAvatarUrl != null
                    ? CachedNetworkImage(
                        imageUrl: property.ownerAvatarUrl!,
                        width: 72.w,
                        height: 72.h,
                        fit: BoxFit.cover,
                        errorWidget: (_, _, _) => avatarPlaceholder,
                      )
                    : avatarPlaceholder,
              ),
              SizedBox(width: AppSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      property.ownerName ?? '—',
                      style: AppTextStyles.cairoFont16BlueBoldW700(),
                    ),
                    Text(
                      property.ownerRole ?? l10n.propertyOwner,
                      style: AppTextStyles.cairoFont14SecondaryMediumW500(),
                    ),
                    if (memberSince != null)
                      Text(
                        l10n.memberSince(
                          '${months[memberSince.month - 1]} ${memberSince.year}',
                        ),
                        style: AppTextStyles.cairoFont10SecondaryMediumW500(),
                      ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.v12),
          Row(
            children: [
              Expanded(
                child: CustomPrimaryButton(
                  text: l10n.call,
                  onPressed: () async {
                    final canProceed = await AuthRequiredDialog.show(context);

                    if (!canProceed || !context.mounted) return;
                  },
                  backgroundColor: Colors.transparent,
                  textColor: AppColors.darkBlue,
                  borderColor: AppColors.darkGrey,
                  size: CustomButtonSize.small,
                  icon: Icons.phone_outlined,
                ),
              ),
              SizedBox(width: AppSpacing.s8),
              Expanded(
                child: CustomPrimaryButton(
                  text: l10n.chat,
                  onPressed: () async {
                    final canProceed = await AuthRequiredDialog.show(context);

                    if (!canProceed || !context.mounted) return;
                  },
                  backgroundColor: Colors.transparent,
                  textColor: AppColors.darkBlue,
                  borderColor: AppColors.darkGrey,
                  size: CustomButtonSize.small,
                  icon: Icons.chat_bubble_outline,
                ),
              ),
              SizedBox(width: AppSpacing.s8),
              Expanded(
                child: CustomPrimaryButton(
                  text: l10n.whatsapp,
                  onPressed: () async {
                    final canProceed = await AuthRequiredDialog.show(context);

                    if (!canProceed || !context.mounted) return;
                  },
                  backgroundColor: Colors.transparent,
                  textColor: AppColors.darkBlue,
                  borderColor: AppColors.darkGrey,
                  size: CustomButtonSize.small,
                  icon: Icons.message_outlined,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
