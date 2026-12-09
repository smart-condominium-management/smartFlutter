import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_condo_mang/core/constants/api_error_codes.dart';
import 'package:smart_condo_mang/core/errors/app_exception.dart';
import 'package:smart_condo_mang/core/errors/error_localizer.dart';
import 'package:smart_condo_mang/l10n/app_localizations.dart';

void main() {
  const allContractCodes = [
    ApiErrorCodes.validationError,
    ApiErrorCodes.condoCodeInvalid,
    ApiErrorCodes.invalidCredentials,
    ApiErrorCodes.unauthorized,
    ApiErrorCodes.tokenExpired,
    ApiErrorCodes.roleNotAllowed,
    ApiErrorCodes.accountNotVerified,
    ApiErrorCodes.accountSuspended,
    ApiErrorCodes.passwordChangeRequired,
    ApiErrorCodes.forbidden,
    ApiErrorCodes.notFound,
    ApiErrorCodes.duplicateReference,
    ApiErrorCodes.phoneAlreadyRegistered,
    ApiErrorCodes.faydaAlreadyRegistered,
    ApiErrorCodes.invalidState,
    ApiErrorCodes.equbMinMembers,
    ApiErrorCodes.alreadyProcessed,
    ApiErrorCodes.payloadTooLarge,
    ApiErrorCodes.unsupportedMediaType,
    ApiErrorCodes.rateLimited,
    ApiErrorCodes.internalError,
  ];

  test('maps all documented contract error codes across en, am, and om without exposing developerMessage', () async {
    for (final code in ['en', 'am', 'om']) {
      final l10n = await AppLocalizations.delegate.load(Locale(code));
      for (final errorCode in allContractCodes) {
        final exception = ServerException(
          'RAW_BACKEND_DEVELOPER_MESSAGE_MUST_NOT_LEAK',
          errorCode: errorCode,
          statusCode: 400,
        );
        final localized = AppErrorLocalizer.messageForException(
          l10n,
          exception,
        );
        expect(localized, isNotEmpty);
        expect(
          localized,
          isNot(contains('RAW_BACKEND_DEVELOPER_MESSAGE_MUST_NOT_LEAK')),
        );
      }
    }
  });
}
