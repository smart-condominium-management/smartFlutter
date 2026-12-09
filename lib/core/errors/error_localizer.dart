import '../../l10n/app_localizations.dart';
import '../constants/api_error_codes.dart';
import 'app_exception.dart';
import 'failure.dart';

/// Maps [AppException], [Failure], and backend `error.code` values to localized
/// user-facing strings (Contract Section 5.5 & Section 20).
///
/// Never returns backend `error.message`.
class AppErrorLocalizer {
  AppErrorLocalizer._();

  static String messageForException(
    AppLocalizations l10n,
    AppException exception,
  ) {
    final code = exception.errorCode;
    if (code != null && code.isNotEmpty) {
      final mapped = messageForCode(l10n, code);
      if (mapped != null) {
        return mapped;
      }
    }

    return switch (exception) {
      NetworkException() => l10n.errNetwork,
      TimeoutException() => l10n.errTimeout,
      RequestCancelledException() => l10n.errCancelled,
      ValidationException() => l10n.errValidation,
      UnauthorizedException() => l10n.errUnauthorized,
      ForbiddenException() => l10n.errForbidden,
      NotFoundException() => l10n.errNotFound,
      ConflictException() => l10n.errInvalidState,
      PayloadTooLargeException() => l10n.errPayloadTooLarge,
      UnsupportedMediaTypeException() => l10n.errUnsupportedMediaType,
      RateLimitedException() => l10n.errRateLimited,
      ServerException() => l10n.errInternal,
      ConfigurationException() => l10n.errConfiguration,
      StorageException() => l10n.errUnknown,
      UnknownAppException() => l10n.errUnknown,
    };
  }

  static String messageForFailure(AppLocalizations l10n, Failure failure) {
    final cause = failure.cause;
    if (cause is AppException) {
      return messageForException(l10n, cause);
    }
    final code = failure.errorCode;
    if (code != null && code.isNotEmpty) {
      return messageForCode(l10n, code) ?? l10n.errUnknown;
    }
    return l10n.errUnknown;
  }

  static String? messageForCode(AppLocalizations l10n, String code) {
    return switch (code) {
      ApiErrorCodes.validationError => l10n.errValidation,
      ApiErrorCodes.condoCodeInvalid => l10n.errCondoCodeInvalid,
      ApiErrorCodes.invalidCredentials => l10n.errInvalidCredentials,
      ApiErrorCodes.unauthorized => l10n.errUnauthorized,
      ApiErrorCodes.tokenExpired => l10n.errTokenExpired,
      ApiErrorCodes.roleNotAllowed => l10n.errRoleNotAllowed,
      ApiErrorCodes.accountNotVerified => l10n.errAccountNotVerified,
      ApiErrorCodes.accountSuspended => l10n.errAccountSuspended,
      ApiErrorCodes.passwordChangeRequired => l10n.errPasswordChangeRequired,
      ApiErrorCodes.forbidden => l10n.errForbidden,
      ApiErrorCodes.notFound => l10n.errNotFound,
      ApiErrorCodes.duplicateReference => l10n.errDuplicateReference,
      ApiErrorCodes.phoneAlreadyRegistered => l10n.errPhoneAlreadyRegistered,
      ApiErrorCodes.faydaAlreadyRegistered => l10n.errFaydaAlreadyRegistered,
      ApiErrorCodes.invalidState => l10n.errInvalidState,
      ApiErrorCodes.equbMinMembers => l10n.errEqubMinMembers,
      ApiErrorCodes.alreadyProcessed => l10n.errAlreadyProcessed,
      ApiErrorCodes.payloadTooLarge => l10n.errPayloadTooLarge,
      ApiErrorCodes.unsupportedMediaType => l10n.errUnsupportedMediaType,
      ApiErrorCodes.rateLimited => l10n.errRateLimited,
      ApiErrorCodes.internalError => l10n.errInternal,
      _ => null,
    };
  }
}
