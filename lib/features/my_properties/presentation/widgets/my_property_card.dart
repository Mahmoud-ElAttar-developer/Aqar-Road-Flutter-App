import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart' as intl;
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class MyPropertyCard extends StatelessWidget {
  const MyPropertyCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.location,
    required this.price,
    this.status = 'للبيع',
    this.onEdit,
    this.onDelete,
    this.onTap,
  });

  final String imagePath;
  final String title;
  final String location;
  final int price;
  final String status;

  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  static const Color _primaryColor = Color(0xFF1F2937);
  static const Color _goldColor = Color(0xFFB7A56A);
  static const Color _backgroundColor = Color(0xFFF8F7EF);
  static const Color _redColor = Color(0xFFB84B4B);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 328.h,
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      clipBehavior: Clip.antiAlias,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildImage(),

            Padding(
              padding: EdgeInsets.fromLTRB(10.w, 7.h, 10.w, 9.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitle(),

                  SizedBox(height: 8.h),

                  _buildLocation(),

                  SizedBox(height: 8.h),

                  _buildPrice(),

                  SizedBox(height: 10.h),

                  _buildActions(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    return SizedBox(
      height: 159.h,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade200,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    size: 30.sp,
                    color: Colors.grey,
                  ),
                );
              },
            ),
          ),

          Positioned(
            top: 7.h,
            right: 7.w,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF0B8F1A),
                borderRadius: BorderRadius.circular(12.r),
              ),
              width: 50.w,
              height: 24.h,
              alignment: Alignment.center,
              child: Text(
                status,
                style: AppTextStyles.cairoFont16BlueBoldW700(
                  fontSize: 12,
                  height: 14 / 12,
                  color: Color(0xffffffff),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
        fontSize: 24,
        height: 1.0,
        color: AppColors.darkerBlue,
      ),
    );
  }

  Widget _buildLocation() {
    return Row(
      children: [
        // Icon(Icons.location_on_outlined, size: 14.sp, color: _goldColor),
        SvgPicture.asset('assets/icons/location-1.svg'),
        SizedBox(width: 4.w),
        Expanded(
          child: Text(
            location,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.cairoFont14PrimaryRegularW400(
              fontSize: 16,
              height: 23 / 16,
              color: Color(0xff43474e),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPrice() {
    return Text(
      '${intl.NumberFormat('#,##0', 'en').format(price).replaceAll(',', '.')} جنيه',
      style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
        fontSize: 14,
        height: 1.0,
        color: Color(0xffb9a666),
      ),
    );
  }

  Widget _buildActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        _buildActionButton(title: 'تعديل', isDelete: false, onPressed: onEdit),

        SizedBox(width: 6.w),

        _buildActionButton(title: 'حذف', isDelete: true, onPressed: onDelete),
      ],
    );
  }

  Widget _buildActionButton({
    required String title,
    required bool isDelete,
    required VoidCallback? onPressed,
  }) {
    final color = isDelete
        ? AppColors.errorNotification
        : AppColors.darkBlueHover;

    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r)),
      height: 39.h,
      width: 106.67.w,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: SvgPicture.asset(
          'assets/icons/tabler_edit.svg',
          color: isDelete ? AppColors.errorNotification : null,
        ),
        label: Text(
          title,
          style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
            fontSize: 12,
            height: 1.0,
            color: isDelete ? AppColors.errorNotification : Color(0xfff5f2e8),
          ),
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: isDelete ? Colors.transparent : color,
          side: BorderSide(color: color, width: 0.8.w),
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ),
    );
  }
}
