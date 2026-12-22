import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_ui_models.dart';

class EditPropertySummaryHeader extends StatelessWidget {
  const EditPropertySummaryHeader({super.key, required this.data});

  final EditPropertyInitialData data;

  String get _purposeLabel => switch (data.purpose.toLowerCase()) {
    'rent' => 'للإيجار',
    'shared' => 'للمشاركة',
    _ => 'للبيع',
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (data.isDemoData)
          Container(
            margin: EdgeInsets.only(bottom: AppSpacing.v12),
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.s12,
              vertical: AppSpacing.v8,
            ),
            decoration: BoxDecoration(
              color: AppColors.waitingAppointmentStatusBG,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              'بيانات تجريبية للمعاينة فقط وليست بيانات عقار محفوظة',
              textAlign: TextAlign.center,
              style: AppTextStyles.cairoFont10SecondaryMediumW500(
                fontSize: 12.sp,
                color: AppColors.waitingAppointmentStatus,
              ),
            ),
          ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.lightGoldActive),
          ),
          clipBehavior: Clip.antiAlias,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
              children: [
                SizedBox(
                  width: 112.w,
                  height: 112.h,
                  child: data.imageUrl.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: data.imageUrl,
                          fit: BoxFit.cover,
                          errorWidget: (_, _, _) => _missingImage(),
                        )
                      : _missingImage(),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.s12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style:
                              AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                                fontSize: 16.sp,
                                color: AppColors.darkerBlue,
                              ),
                        ),
                        SizedBox(height: AppSpacing.v8),
                        Wrap(
                          spacing: AppSpacing.s8,
                          runSpacing: AppSpacing.v8,
                          children: [
                            _summaryChip(data.propertyType),
                            _summaryChip(_purposeLabel),
                            _summaryChip(data.status),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _missingImage() {
    return Container(
      color: AppColors.lightGrey,
      alignment: Alignment.center,
      child: Icon(
        Icons.image_not_supported_outlined,
        color: AppColors.darkGrey,
        size: 30.r,
      ),
    );
  }

  Widget _summaryChip(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.lightGoldHover,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label,
        style: AppTextStyles.cairoFont10SecondaryMediumW500(
          fontSize: 11.sp,
          color: AppColors.normalBlue,
        ),
      ),
    );
  }
}
