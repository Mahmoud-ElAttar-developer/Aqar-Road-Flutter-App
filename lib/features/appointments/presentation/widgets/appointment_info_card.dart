import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_method.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/presentation/utils/appointment_formatter.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class AppointmentInfoCard extends StatelessWidget {
  const AppointmentInfoCard({
    super.key,
    required this.appointment,
    required this.languageCode,
  });

  final AppointmentModel appointment;
  final String languageCode;

  String _methodText(AppLocalizations l10n) {
    switch (appointment.method) {
      case AppointmentMethod.inPerson:
        return l10n.methodInPerson;
      case AppointmentMethod.phoneCall:
        return l10n.phoneCall;
      case AppointmentMethod.videoCall:
        return l10n.methodVideoCall;
      case AppointmentMethod.unknown:
        return '-';
    }
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.v8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96.w,
            child: Text(
              label,
              style: AppTextStyles.cairoFont14SecondaryMediumW500(),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.cairoFont14PrimaryRegularW400(),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String? notes = appointment.notes?.trim();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.s16,
        vertical: AppSpacing.v8,
      ),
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
      child: Column(
        children: [
          _row(
            l10n.appointmentDateLabel,
            AppointmentFormatter.date(appointment.scheduledAtUtc, languageCode),
          ),
          const Divider(height: 1, color: AppColors.lightGoldActive),
          _row(
            l10n.appointmentTimeLabel,
            AppointmentFormatter.timeRange(
              appointment.scheduledAtUtc,
              appointment.endsAtUtc,
              languageCode,
            ),
          ),
          const Divider(height: 1, color: AppColors.lightGoldActive),
          _row(l10n.appointmentMethodLabel, _methodText(l10n)),
          if (notes != null && notes.isNotEmpty) ...[
            const Divider(height: 1, color: AppColors.lightGoldActive),
            _row(l10n.additionalNotes, notes),
          ],
        ],
      ),
    );
  }
}
