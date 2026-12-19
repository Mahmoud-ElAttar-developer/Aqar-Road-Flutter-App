import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_media/property_media_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_media/property_media_state.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/media_upload/image_preview_tile.dart';

/// Selected images counter, horizontal preview list, and validation/upload state.
class MediaUploadSection extends StatelessWidget {
  const MediaUploadSection({super.key, required this.showMinImagesError});

  final bool showMinImagesError;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyMediaCubit>();

    return BlocBuilder<PropertyMediaCubit, PropertyMediaState>(
      buildWhen: (previous, current) =>
          previous.images != current.images ||
          previous.mediaErrorMessage != current.mediaErrorMessage ||
          previous.isUploadingMedia != current.isUploadingMedia ||
          previous.mediaUploadError != current.mediaUploadError,
      builder: (context, state) {
        final canAdd = state.canAddMoreImages && !state.isUploadingMedia;
        final errorText =
            state.mediaUploadError ??
            state.mediaErrorMessage ??
            (showMinImagesError && !state.hasMinImages
                ? 'يرجى إضافة ${state.imageRules.minImages} صور على الأقل للمتابعة'
                : null);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'الصور المختارة (${state.images.length}/${state.imageRules.maxImages})',
                  style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                    fontSize: 15,
                    color: AppColors.colorTextPrimary,
                  ),
                ),
                DottedBorder(
                  options: CircularDottedBorderOptions(
                    color: canAdd
                        ? AppColors.colorTextSecondary
                        : AppColors.darkGrey,
                    strokeWidth: 1.2,
                    dashPattern: const [3, 3],
                    padding: EdgeInsets.zero,
                  ),
                  child: GestureDetector(
                    onTap: canAdd ? cubit.pickImages : null,
                    child: Container(
                      width: 34.r,
                      height: 34.r,
                      alignment: Alignment.center,
                      color: Colors.transparent,
                      child: Icon(
                        Icons.add,
                        size: 18.r,
                        color: canAdd
                            ? AppColors.colorTextPrimary
                            : AppColors.colorTextSecondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (state.images.isNotEmpty) ...[
              SizedBox(height: AppSpacing.v12),
              SizedBox(
                height: 98.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.images.length,
                  separatorBuilder: (_, _) => SizedBox(width: AppSpacing.s12),
                  itemBuilder: (_, index) {
                    final image = state.images[index];
                    return ImagePreviewTile(
                      image: image,
                      onRemove: state.isUploadingMedia
                          ? null
                          : () => cubit.removeImage(image.id),
                    );
                  },
                ),
              ),
            ],
            if (state.isUploadingMedia || state.allMediaUploaded) ...[
              SizedBox(height: AppSpacing.v8),
              Text(
                state.isUploadingMedia
                    ? 'جاري رفع الصور (${state.uploadedImagesCount}/${state.images.length})'
                    : 'تم رفع جميع الصور (${state.uploadedImagesCount}/${state.images.length})',
                style: AppTextStyles.cairoFont10SecondaryMediumW500(
                  fontSize: 12,
                  color: state.isUploadingMedia
                      ? AppColors.normalBlue
                      : AppColors.confirmedAppointmentStatus,
                ),
              ),
            ],
            if (errorText != null) ...[
              SizedBox(height: AppSpacing.v8),
              Text(
                errorText,
                style: AppTextStyles.cairoFont10SecondaryMediumW500(
                  fontSize: 12,
                  color: AppColors.redColor,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
