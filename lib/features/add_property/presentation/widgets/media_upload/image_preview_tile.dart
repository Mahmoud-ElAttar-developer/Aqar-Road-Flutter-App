import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/features/add_property/data/models/uploaded_image_model.dart';

class ImagePreviewTile extends StatelessWidget {
  const ImagePreviewTile({
    super.key,
    required this.image,
    required this.onRemove,
  });

  final UploadedImageModel image;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.file(
            File(image.url),
            width: 106.w,
            height: 86.h,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              width: 106.w,
              height: 86.h,
              color: AppColors.lightGrey,
              alignment: Alignment.center,
              child: const Icon(
                Icons.broken_image_outlined,
                color: AppColors.colorTextSecondary,
              ),
            ),
          ),
        ),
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
