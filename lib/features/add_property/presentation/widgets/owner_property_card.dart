import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import 'add_property_loading.dart';

class OwnerPropertyCard extends StatelessWidget {
  const OwnerPropertyCard({
    super.key,
    required this.property,
    required this.onEdit,
    required this.onDelete,
    this.isDeleting = false,
  });

  final PropertyCardModel property;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final bool isDeleting;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final badge = switch (property.purpose.trim().toLowerCase()) {
      'sale' => loc.forSale,
      'rent' => loc.forRent,
      'shared' => loc.forSharing,
      _ => '',
    };

    final missingImage = Container(
      color: AppColors.lightGrey,
      child: Icon(
        Icons.image_not_supported_outlined,
        size: 30.r,
        color: AppColors.darkGrey,
      ),
    );

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.lightGoldHover,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFF0ECE4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 358 / 159,
            child: Stack(
              fit: StackFit.expand,
              children: [
                property.imageUrl.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: property.imageUrl,
                        fit: BoxFit.contain,
                        placeholder: (_, _) =>
                            Center(child: AddPropertyLoading(size: 28.r)),
                        errorWidget: (_, _, _) => missingImage,
                      )
                    : missingImage,
                badge.isNotEmpty
                    ? PositionedDirectional(
                        top: 8.h,
                        start: 7.w,
                        child: Container(
                          constraints: BoxConstraints(
                            minWidth: 50.w,
                            minHeight: 24.h,
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0B8F1A),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Text(
                            badge,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.cairoFont16BlueBoldW700(
                              fontSize: 12.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: 8.w,
              end: 10.w,
              bottom: 13.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  property.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                    fontSize: 24.sp,
                    color: const Color(0xFF050615),
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/location-1.svg',
                      width: 24.r,
                      height: 24.r,
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Text(
                        property.locationLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.cairoFont14PrimaryRegularW400(
                          fontSize: 16.sp,
                          color: const Color(0xFF43474E),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '${property.price} ${loc.egyptianPound}',
                    style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                      fontSize: 18.sp,
                      color: AppColors.normalGold,
                    ),
                  ),
                ),
                SizedBox(height: 14.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    _actionButton(
                      label: loc.editPropertyAction,
                      color: AppColors.lightGoldHover,
                      background: AppColors.darkBlueHover,
                      icon: SvgPicture.asset(
                        'assets/icons/tabler_edit.svg',
                        width: 24.r,
                        height: 24.r,
                        colorFilter: const ColorFilter.mode(
                          AppColors.lightGoldHover,
                          BlendMode.srcIn,
                        ),
                      ),
                      onPressed: onEdit,
                    ),
                    SizedBox(width: 4.w),
                    _actionButton(
                      label: loc.deletePropertyAction,
                      color: AppColors.errorNotification,
                      background: Colors.transparent,
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        size: 22.r,
                        color: AppColors.errorNotification,
                      ),
                      isLoading: isDeleting,
                      onPressed: onDelete,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton({
    required String label,
    required Color color,
    required Color background,
    required Widget icon,
    required VoidCallback onPressed,
    bool isLoading = false,
  }) {
    final style = OutlinedButton.styleFrom(
      foregroundColor: color,
      backgroundColor: background,
      minimumSize: Size(106.67.w, 39.h),
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      side: BorderSide(color: color),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      textStyle: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
        fontSize: 12.sp,
      ),
    );

    if (isLoading) {
      return OutlinedButton(
        onPressed: null,
        style: style,
        child: AddPropertyLoading(size: 20.r, color: color),
      );
    }

    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: icon,
      label: Text(label),
      style: style,
    );
  }
}
