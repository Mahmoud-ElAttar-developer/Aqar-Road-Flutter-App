import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

extension FailureMessages on Failure {
  String userMessage(AppLocalizations l10n) {
    if (isConnectionError) return l10n.noInternetConnection;

    if (code == 'Auth.RoleNotAllowed') return l10n.roleNotAllowed;

    if (statusCode == 429) return l10n.tooManyRequests;

    // Server problems
    if (statusCode == null || statusCode! >= 500) return l10n.unknownError;

    if (fieldErrors.isNotEmpty) {
      return fieldErrors.values.expand((messages) => messages).join('\n');
    }

    if (serverMessage != null && serverMessage!.isNotEmpty) {
      return serverMessage!;
    }

    return l10n.unknownError;
  }

  String codeErrorMessage(AppLocalizations l10n) {
    if (isConnectionError) return l10n.noInternetConnection;

    if (statusCode == 429) return l10n.tooManyRequests;

    final int? status = statusCode;

    if (status != null && status >= 400 && status < 500) {
      return l10n.invalidOrExpiredCode;
    }

    return l10n.unknownError;
  }
}
