import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/appointments/presentation/views/add_new_appointment_view.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/appointment_card.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/appointments_count_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/calendar_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/show_all_appointments_button.dart';

class AppointmentsView extends StatefulWidget {
  const new({super.key});

  @override
  State<AppointmentsView> createState() => _AppointmentsViewState();
}

class _AppointmentsViewState extends State<AppointmentsView> {
  final GlobalKey<CalendarWidgetState> calendarKey =
      GlobalKey<CalendarWidgetState>();
  int? day;
  int? month;

  List<String> months = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF8F6F0),
      appBar: CustomAppBar(title: 'التقويم'),
      body: SafeArea(
        child: ListView(
          children: [
            SizedBox(height: AppSpacing.v16),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppointmentsCountWidget(
                    svgIcon: 'assets/icons/calender.svg',
                    count: 4,
                    title: 'هذا الشهر',
                  ),
                  AppointmentsCountWidget(
                    svgIcon: 'assets/icons/done.svg',
                    count: 3,
                    countColor: AppColors.confirmedAppointmentLine,
                    title: 'مؤكدة',
                  ),
                  AppointmentsCountWidget(
                    svgIcon: 'assets/icons/clock.svg',
                    count: 1,
                    title: 'منتهية',
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.v16),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: CustomPrimaryButton(
                text: 'موعد جديد +',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => AddNewAppointmentView(),
                    ),
                  );
                },
                backgroundColor: AppColors.normalGold,
                textColor: Color(0xffffffff),
              ),
            ),
            SizedBox(height: AppSpacing.v32),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'اختر التاريخ لعرض المواعيد المتاحة',
                    style: AppTextStyles.cairoFont16BlueBoldW700(
                      fontSize: 12,
                      height: 16 / 12,
                      color: Color(0xff6b7280),
                    ),
                  ),
                  ShowAllApointmentsButton(
                    onTap: () {
                      calendarKey.currentState!.clearSelection();
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.v16),
            Center(
              child: CalendarWidget(
                key: calendarKey,
                onDateSelected: (date) {
                  setState(() {
                    day = date?.day;
                    month = date?.month;
                  });
                  debugPrint('Selected date: $date');
                },
              ),
            ),
            SizedBox(height: AppSpacing.v16),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    day != null && month != null
                        ? '$day ${months[month! - 1]}'
                        : 'الكل',
                    style: AppTextStyles.cairoFont16BlueBoldW700(),
                  ),
                  Text(
                    '20 مواعيد',
                    style: AppTextStyles.cairoFont16BlueBoldW700(
                      fontSize: 12,
                      height: 16 / 12,
                      color: Color(0xff6b7280),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.v16),

            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: Column(
                children: [
                  AppointmentCard(
                    title: 'معاينة شقة مدينة نصر',
                    date: '10:00 ص - 17 أغسطس',
                    status: AppointmentStatus.confirmed,
                    onTap: () {},
                  ),

                  SizedBox(height: 12.h),

                  AppointmentCard(
                    title: 'اجتماع مع وكيل عقارات',
                    date: '02:00 م - 17 أغسطس',
                    status: AppointmentStatus.confirmed,
                  ),

                  SizedBox(height: 12.h),

                  AppointmentCard(
                    title: 'معاينة فيلا الشيخ زايد',
                    date: '11:30 ص - 20 أغسطس',
                    status: AppointmentStatus.pending,
                  ),

                  SizedBox(height: 20.h),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'المواعيد المنتهية',
                      style: AppTextStyles.cairoFont16BlueBoldW700(),
                    ),
                  ),

                  SizedBox(height: 12.h),

                  AppointmentCard(
                    title: 'معاينة شقة المعادي',
                    date: '04:00 م - 10 أغسطس',
                    status: AppointmentStatus.expired,
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.s32),
            SizedBox(height: AppSpacing.s32),
          ],
        ),
      ),
    );
  }
}
