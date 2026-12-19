import 'package:real_estate_app/core/errors/failure_messages.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

extension AppointmentFailureMessages on Failure {
  String appointmentMessage(AppLocalizations l10n) {
    if (isConnectionError) return l10n.noInternetConnection;

    switch (statusCode) {
      case 403:
        return l10n.noPermissionForAction;
      case 404:
        return l10n.appointmentNotFound;
      case 409:
        return l10n.appointmentStateConflict;
    }

    return userMessage(l10n);
  }
}
