import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_status.dart';

enum AppointmentAction { reschedule, cancel, confirm, reject, complete, noShow }

class AppointmentPermissions {

  static bool isBuyer(AppointmentModel appointment, String? userId) {
    return userId != null && userId == appointment.inquirerId;
  }

  static bool isOwner(AppointmentModel appointment, String? userId) {
    return userId != null &&
        (userId == appointment.propertyOwnerId ||
            userId == appointment.assignedToUserId);
  }

  static List<AppointmentAction> actionsFor(
    AppointmentModel appointment,
    String? userId, {
    DateTime? now,
  }) {
    final actions = <AppointmentAction>{};
    final status = appointment.status;
    final DateTime current = now ?? DateTime.now();

    if (isBuyer(appointment, userId) && status.isActive) {
      actions.add(AppointmentAction.reschedule);
      actions.add(AppointmentAction.cancel);
    }

    if (isOwner(appointment, userId)) {
      if (status == AppointmentStatus.pending) {
        actions.add(AppointmentAction.confirm);
        actions.add(AppointmentAction.reject);
      }

      if (status == AppointmentStatus.confirmed) {
        if (current.isAfter(appointment.scheduledAtUtc)) {
          actions.add(AppointmentAction.complete);
          actions.add(AppointmentAction.noShow);
        }

        actions.add(AppointmentAction.cancel);
      }
    }

    return AppointmentAction.values.where(actions.contains).toList();
  }
}
