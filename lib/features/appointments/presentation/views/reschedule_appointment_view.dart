import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/appointment_card.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/calendar_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/time_slot_grid.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class RescheduleAppointmentView extends StatefulWidget {
  const RescheduleAppointmentView({super.key, required this.appointment});

  final AppointmentModel appointment;

  @override
  State<RescheduleAppointmentView> createState() =>
      _RescheduleAppointmentViewState();
}

class _RescheduleAppointmentViewState extends State<RescheduleAppointmentView> {
  static const List<TimeOfDay> _slots = [
    TimeOfDay(hour: 9, minute: 0),
    TimeOfDay(hour: 10, minute: 0),
    TimeOfDay(hour: 11, minute: 0),
    TimeOfDay(hour: 12, minute: 0),
    TimeOfDay(hour: 13, minute: 0),
    TimeOfDay(hour: 14, minute: 30),
    TimeOfDay(hour: 16, minute: 0),
    TimeOfDay(hour: 18, minute: 0),
  ];

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  DateTime _combine(DateTime date, TimeOfDay time) {
    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  bool _isPast(DateTime date, TimeOfDay time) {
    return _combine(date, time).isBefore(DateTime.now());
  }

  DateTime? get _newStart {
    final date = _selectedDate;
    final time = _selectedTime;

    return date == null || time == null ? null : _combine(date, time);
  }

  bool get _canConfirm {
    final start = _newStart;

    return start != null && start.isAfter(DateTime.now());
  }

  void _onDateSelected(DateTime? date) {
    setState(() {
      _selectedDate = date;

      final time = _selectedTime;
      if (date != null && time != null && _isPast(date, time)) {
        _selectedTime = null;
      }
    });
  }

  void _confirm() {
    final start = _newStart;

    if (start == null) return;

    final Duration original = widget.appointment.duration;
    final Duration duration = original > Duration.zero
        ? original
        : const Duration(hours: 1);

    Navigator.of(context)
        .pop(DateTimeRange(start: start, end: start.add(duration)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String languageCode = Localizations.localeOf(context).languageCode;
    final appointment = widget.appointment;
    final DateTime? selectedDate = _selectedDate;

    return Scaffold(
      backgroundColor: const Color(0xffF8F6F0),
      appBar: CustomAppBar(
        title: l10n.rescheduleAppointment,
        showBackButton: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.v16,
          ),
          children: [
            // Current appointment.
            AppointmentCard(
              title: appointment.propertyTitle,
              date: appointment.scheduledAtUtc,
              status: appointment.status,
            ),
            SizedBox(height: AppSpacing.v24),

            Text(
              l10n.chooseNewAppointmentTime,
              style: AppTextStyles.cairoFont16BlueBoldW700(),
            ),
            SizedBox(height: AppSpacing.v16),

            // Date.
            Text(
              l10n.selectDate,
              style: AppTextStyles.cairoFont14PrimaryRegularW400(),
            ),
            SizedBox(height: AppSpacing.v8),
            Center(
              child: CalendarWidget(
                minimumDate: DateUtils.dateOnly(DateTime.now()),
                onDateSelected: _onDateSelected,
              ),
            ),
            SizedBox(height: AppSpacing.v24),

            // Time.
            Text(
              l10n.selectTime,
              style: AppTextStyles.cairoFont14PrimaryRegularW400(),
            ),
            SizedBox(height: AppSpacing.v12),
            TimeSlotGrid(
              slots: _slots,
              selected: _selectedTime,
              languageCode: languageCode,
              isSlotEnabled: (slot) =>
                  selectedDate == null || !_isPast(selectedDate, slot),
              onSelected: (slot) => setState(() => _selectedTime = slot),
            ),
            SizedBox(height: AppSpacing.v32),

            CustomPrimaryButton(
              text: l10n.confirmNewTime,
              onPressed: _confirm,
              isEnabled: _canConfirm,
              width: double.infinity,
              backgroundColor: AppColors.normalGold,
              textColor: Colors.white,
              hoverColor: AppColors.normalGoldHover,
              pressedColor: AppColors.normalGoldActive,
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
