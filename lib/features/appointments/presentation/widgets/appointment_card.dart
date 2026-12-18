import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_status.dart';

// enum AppointmentStatus { confirmed, pending, completed }

class AppointmentCard extends StatelessWidget {
  const AppointmentCard({
    super.key,
    required this.title,
    required this.date,
    required this.status,
    this.onTap,
  });

  final String title;
  final DateTime date;
  final AppointmentStatus status;
  final VoidCallback? onTap;

  Color get _statusColor {
    switch (status) {
      case AppointmentStatus.confirmed:
        return AppColors.confirmedAppointmentStatus;
      case AppointmentStatus.pending:
        return AppColors.waitingAppointmentStatus;
      case AppointmentStatus.completed:
        return AppColors.endedAppointmentStatus;
      case AppointmentStatus.cancelled:
        return AppColors.endedAppointmentStatus;
      case AppointmentStatus.rejected:
        return AppColors.endedAppointmentStatus;
      case AppointmentStatus.noShow:
        return Colors.white;
    }
  }

  Color get _statusBackground {
    switch (status) {
      case AppointmentStatus.confirmed:
        return AppColors.confirmedAppointmentStatusBG;
      case AppointmentStatus.pending:
        return AppColors.waitingAppointmentStatusBG;
      case AppointmentStatus.completed:
        return AppColors.endedAppointmentStatusBG;
      case AppointmentStatus.cancelled:
        return AppColors.endedAppointmentStatusBG;
      case AppointmentStatus.rejected:
        return AppColors.endedAppointmentStatusBG;
      case AppointmentStatus.noShow:
        return Colors.white;
    }
  }

  Color get _statusRightIndicator {
    switch (status) {
      case AppointmentStatus.confirmed:
        return AppColors.confirmedAppointmentLine;
      case AppointmentStatus.pending:
        return AppColors.waitingAppointmentLine;
      case AppointmentStatus.completed:
        return AppColors.endedAppointmentLine;
      case AppointmentStatus.cancelled:
        return AppColors.endedAppointmentLine;
      case AppointmentStatus.rejected:
        return AppColors.endedAppointmentLine;
      case AppointmentStatus.noShow:
        return Colors.white;
    }
  }

  String get _statusText {
    switch (status) {
      case AppointmentStatus.confirmed:
        return 'مؤكد';
      case AppointmentStatus.pending:
        return 'بانتظار التأكيد';
      case AppointmentStatus.completed:
        return 'منتهي';
      case AppointmentStatus.cancelled:
        return 'ملغي';
      case AppointmentStatus.rejected:
        return 'مرفوض';
      case AppointmentStatus.noShow:
        return 'مجهول';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: 77.5.h,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 8.r,
                offset: Offset(0, 2.h),
              ),
            ],
          ),
          child: Row(
            children: [
              // Right status indicator
              Container(width: 4.w, color: _statusRightIndicator),

              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 12.h,
                  ),
                  child: Row(
                    children: [
                      // Appointment information
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.cairoFont16BlueBoldW700(),
                            ),

                            SizedBox(height: 7.h),

                            Row(
                              children: [
                                Icon(
                                  Icons.access_time_rounded,
                                  size: 16.sp,
                                  color: const Color(0xff6b7280),
                                ),
                                SizedBox(width: 4.w),
                                Flexible(
                                  child: Text(
                                    intl.DateFormat('hh:mm a - d MMMM', 'ar')
                                        .format(date)
                                        .replaceAll('AM', 'ص')
                                        .replaceAll('PM', 'م'),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        AppTextStyles.cairoFont16BlueBoldW700(
                                          fontSize: 12,
                                          color: Color(0xff6b7280),
                                          height: 16 / 12,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(width: 8.w),

                      // Status
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 9.w,
                          vertical: 5.h,
                        ),
                        decoration: BoxDecoration(
                          color: _statusBackground,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (status == AppointmentStatus.confirmed) ...[
                              Icon(
                                Icons.check,
                                color: _statusColor,
                                size: 16.sp,
                              ),
                              SizedBox(width: 3.w),
                            ],
                            Text(
                              _statusText,
                              style: AppTextStyles.cairoFont16BlueBoldW700(
                                fontSize: 12,
                                color: _statusColor,
                                height: 16 / 12,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(width: 9.w),

                      // Navigation arrow
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 24.sp,
                        color: const Color(0xff6b7280),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
