import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/card_shared/widgets_card/custom_card_image.dart';
import 'package:real_estate_app/features/add_property/data/models/uploaded_image_model.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_loading.dart';

class ImagePreviewTile extends StatelessWidget {
  const ImagePreviewTile({
    super.key,
    required this.image,
    required this.onRemove,
  });

  final UploadedImageModel image;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final status = image.uploadStatus;
    final canRemove =
        onRemove != null &&
        status != MediaUploadStatus.uploading &&
        status != MediaUploadStatus.uploaded;
    final localPath = image.localPath;
    final remoteUrl = image.remoteUrl;

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: localPath.isNotEmpty && !localPath.startsWith('http')
              ? Image.file(
                  File(localPath),
                  width: 106.w,
                  height: 86.h,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      remoteUrl != null && remoteUrl.isNotEmpty
                      ? CustomCardImage(
                          image: remoteUrl,
                          width: 106.w,
                          height: 86.h,
                        )
                      : Container(
                          width: 106.w,
                          height: 86.h,
                          color: AppColors.lightGrey,
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.broken_image_outlined,
                            color: AppColors.colorTextSecondary,
                          ),
                        ),
                )
              : CustomCardImage(
                  image: remoteUrl ?? localPath,
                  width: 106.w,
                  height: 86.h,
                ),
        ),
        if (status == MediaUploadStatus.uploading)
          Container(
            width: 106.w,
            height: 86.h,
            decoration: BoxDecoration(
              color: AppColors.darkerBlue.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: AddPropertyLoading(
                size: 24.r,
                color: Colors.white,
              ),
            ),
          ),
        if (status == MediaUploadStatus.uploaded ||
            status == MediaUploadStatus.failed)
          PositionedDirectional(
            bottom: 6,
            start: 6,
            child: CircleAvatar(
              radius: 10.r,
              backgroundColor: status == MediaUploadStatus.uploaded
                  ? AppColors.confirmedAppointmentStatus
                  : AppColors.redColor,
              child: Icon(
                status == MediaUploadStatus.uploaded
                    ? Icons.check
                    : Icons.error_outline,
                size: 13.r,
                color: Colors.white,
              ),
            ),
          ),
        if (canRemove)
          PositionedDirectional(
            top: 6,
            end: 6,
            child: GestureDetector(
              onTap: onRemove,
              child: CircleAvatar(
                radius: 11.r,
                backgroundColor: AppColors.darkerBlue.withValues(alpha: 0.72),
                child: Icon(Icons.close, size: 14.r, color: Colors.white),
              ),
            ),
          ),
      ],
    );
  }
}
