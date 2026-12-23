import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_status.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_cubit.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_state.dart';

import 'package:real_estate_app/features/appointments/presentation/views/add_new_appointment_view.dart';
import 'package:real_estate_app/features/appointments/presentation/views/appointment_details_view.dart';

import 'package:real_estate_app/features/appointments/presentation/widgets/appointment_card.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/appointments_count_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/calendar_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/show_all_appointments_button.dart';

class AppointmentsView extends StatefulWidget {
  const AppointmentsView({super.key});

  @override
  State<AppointmentsView> createState() => _AppointmentsViewState();
}

class _AppointmentsViewState extends State<AppointmentsView> {
  final GlobalKey<CalendarWidgetState> calendarKey =
      GlobalKey<CalendarWidgetState>();

  int? day;
  int? month;
  DateTime? selectedDate;

  final List<String> months = [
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

    return BlocProvider(
      create: (context) => getIt<AppointmentCubit>()..getAppointments(),
      child: Scaffold(
        backgroundColor: const Color(0xffF8F6F0),
        appBar: CustomAppBar(title: l10n.appointmentCalendar),
        body: SafeArea(
          child: BlocBuilder<AppointmentCubit, AppointmentState>(
            builder: (context, state) {
              if (state.status == AppointmentFetchStatus.loading) {
                return CustomLoadingIndicator();
              }

              if (state.status == AppointmentFetchStatus.failure) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(state.errorMessage ?? l10n.unknownError),
                      SizedBox(height: 12.h),
                      ElevatedButton(
                        onPressed: () {
                          context.read<AppointmentCubit>().getAppointments();
                        },
                        child: Text(l10n.retry),
                      ),
                    ],
                  ),
                );
              }

              final appointments = state.appointments;
              final enabledDates = appointments
                  .map(
                    (appointment) => DateUtils.dateOnly(
                      appointment.scheduledAtUtc.toLocal(),
                    ),
                  )
                  .toSet();

              final dateFilteredAppointments = selectedDate == null
                  ? appointments
                  : appointments.where((appointment) {
                      final appointmentDate = appointment.scheduledAtUtc
                          .toLocal();

                      return appointmentDate.year == selectedDate!.year &&
                          appointmentDate.month == selectedDate!.month &&
                          appointmentDate.day == selectedDate!.day;
                    }).toList();

              final activeAppointments = dateFilteredAppointments
                  .where(
                    (appointment) =>
                        appointment.status != AppointmentStatus.completed &&
                        appointment.status != AppointmentStatus.cancelled,
                  )
                  .toList();

              final completedAppointments = dateFilteredAppointments
                  .where(
                    (appointment) =>
                        appointment.status == AppointmentStatus.completed ||
                        appointment.status == AppointmentStatus.cancelled,
                  )
                  .toList();

              return ListView(
                children: [
                  SizedBox(height: AppSpacing.v16),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: AppointmentsCountWidget(
                            svgIcon: 'assets/icons/calender.svg',
                            count: dateFilteredAppointments.length,
                            title: l10n.appointmentsCountLabel,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: AppointmentsCountWidget(
                            svgIcon: 'assets/icons/done.svg',
                            count: dateFilteredAppointments
                                .where(
                                  (appointment) =>
                                      appointment.status ==
                                      AppointmentStatus.confirmed,
                                )
                                .length,
                            countColor: AppColors.confirmedAppointmentLine,
                            title: l10n.confirmedCountLabel,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: AppointmentsCountWidget(
                            svgIcon: 'assets/icons/clock.svg',
                            count: completedAppointments.length,
                            title: l10n.finishedCountLabel,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSpacing.v16),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
                    child: CustomPrimaryButton(
                      text: l10n.addNewAppointment,
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AddNewAppointmentView(),
                          ),
                        );

                        if (result == true && context.mounted) {
                          context.read<AppointmentCubit>().getAppointments();
                        }
                      },
                      backgroundColor: AppColors.normalGold,
                      textColor: const Color(0xffffffff),
                    ),
                  ),

                  SizedBox(height: AppSpacing.v32),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            l10n.chooseDateToViewAppointments,
                            style: AppTextStyles.cairoFont16BlueBoldW700(
                              fontSize: 12,
                              height: 16 / 12,
                              color: const Color(0xff6b7280),
                            ),
                          ),
                        ),
                        ShowAllApointmentsButton(
                          onTap: () {
                            calendarKey.currentState?.clearSelection();

                            setState(() {
                              selectedDate = null;
                              day = null;
                              month = null;
                            });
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
                          selectedDate = date;
                          day = date?.day;
                          month = date?.month;
                        });
                      },
                    ),
                  ),

                  SizedBox(height: AppSpacing.v16),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          day != null && month != null
                              ? '$day ${months[month! - 1]}'
                              : l10n.all,
                          style: AppTextStyles.cairoFont16BlueBoldW700(),
                        ),
                        Text(
                          '${dateFilteredAppointments.length} ${l10n.appointmentsCountLabel}',
                          style: AppTextStyles.cairoFont16BlueBoldW700(
                            fontSize: 12,
                            height: 16 / 12,
                            color: const Color(0xff6b7280),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSpacing.v16),

                  dateFilteredAppointments.isEmpty
                      ? Center(
                          child: Text(
                            l10n.noAppointments,
                            style:
                                AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
                          ),
                        )
                      : Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppSpacing.s16,
                              ),
                              child: activeAppointments.isEmpty
                                  ? Center(
                                      child: Text(
                                        l10n.noActiveAppointments,
                                        style:
                                            AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
                                      ),
                                    )
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount: activeAppointments.length,
                                      itemBuilder: (context, index) {
                                        final appointment =
                                            activeAppointments[index];

                                        return Column(
                                          children: [
                                            AppointmentCard(
                                              title: appointment.propertyTitle,
                                              date: appointment.scheduledAtUtc,
                                              status: appointment.status,
                                              onTap: () {
                                                Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        AppointmentDetailsView(
                                                          appointment:
                                                              appointment,
                                                        ),
                                                  ),
                                                );
                                              },
                                            ),
                                            SizedBox(height: 12.h),
                                          ],
                                        );
                                      },
                                    ),
                            ),

                            SizedBox(height: 20.h),

                            Visibility(
                              visible: completedAppointments.isNotEmpty,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSpacing.s16,
                                ),
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    l10n.expiredAppointments,
                                    style:
                                        AppTextStyles.cairoFont16BlueBoldW700(),
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: 12.h),

                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppSpacing.s16,
                              ),
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: completedAppointments.length,
                                itemBuilder: (context, index) {
                                  final appointment =
                                      completedAppointments[index];

                                  return Column(
                                    children: [
                                      AppointmentCard(
                                        title: appointment.propertyTitle,
                                        date: appointment.scheduledAtUtc,
                                        status: appointment.status,
                                        onTap: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  AppointmentDetailsView(
                                                    appointment: appointment,
                                                  ),
                                            ),
                                          );
                                        },
                                      ),
                                      SizedBox(height: 12.h),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ],
                        ),

                  SizedBox(height: AppSpacing.s32),
                  SizedBox(height: AppSpacing.s32),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
