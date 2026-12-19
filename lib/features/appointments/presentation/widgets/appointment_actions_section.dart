import 'package:flutter/material.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_permissions.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class AppointmentActionsSection extends StatelessWidget {
  const AppointmentActionsSection({
    super.key,
    required this.actions,
    required this.onAction,
    this.runningAction,
    this.isBusy = false,
  });

  final List<AppointmentAction> actions;
  final ValueChanged<AppointmentAction> onAction;

  final AppointmentAction? runningAction;

  final bool isBusy;

  String _label(AppLocalizations l10n, AppointmentAction action) {
    switch (action) {
      case AppointmentAction.reschedule:
        return l10n.rescheduleAppointment;
      case AppointmentAction.cancel:
        return l10n.cancelAppointment;
      case AppointmentAction.confirm:
        return l10n.confirmAppointment;
      case AppointmentAction.reject:
        return l10n.rejectAppointment;
      case AppointmentAction.complete:
        return l10n.markAppointmentCompleted;
      case AppointmentAction.noShow:
        return l10n.markAppointmentNoShow;
    }
  }

  bool _isFilled(AppointmentAction action) =>
      action == AppointmentAction.confirm ||
      action == AppointmentAction.complete;

  bool _isDestructive(AppointmentAction action) =>
      action == AppointmentAction.cancel ||
      action == AppointmentAction.reject ||
      action == AppointmentAction.noShow;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final action in actions) ...[
          CustomPrimaryButton(
            text: _label(l10n, action),
            onPressed: () => onAction(action),
            isLoading: runningAction == action,
            isEnabled: !isBusy,
            width: double.infinity,
            backgroundColor: _isFilled(action)
                ? AppColors.normalGold
                : Colors.white,
            textColor: _isFilled(action)
                ? Colors.white
                : (_isDestructive(action)
                      ? AppColors.redColor
                      : AppColors.normalGold),
            borderColor: _isFilled(action)
                ? null
                : (_isDestructive(action)
                      ? AppColors.redColor
                      : AppColors.normalGold),
            hoverColor: _isFilled(action) ? AppColors.normalGoldHover : null,
            pressedColor: _isFilled(action)
                ? AppColors.normalGoldActive
                : null,
          ),
          SizedBox(height: AppSpacing.v12),
        ],
      ],
    );
  }
}
