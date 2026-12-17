import '../../l10n/app_localizations.dart';
import '../constants/api_error_codes.dart';
import 'app_exception.dart';

class AppErrorLocalizer {
  AppErrorLocalizer._();

  /// Returns the localized message for [error], preferring the documented
  /// `error.code` and falling back by exception type. Never shows
  /// `error.message`.
  static String messageForException(
    AppLocalizations l10n,
    AppException error,
  ) {
    final code = error.errorCode;

    if (code != null) {
      final byCode = _messageForCode(l10n, code, error);
      if (byCode != null) return byCode;
    }

    return _messageForType(l10n, error);
  }

  static String? _messageForCode(
    AppLocalizations l10n,
    String code,
    AppException error,
  ) {
    switch (code) {
      case ApiErrorCodes.validationError:
        final fields = error.details
            .map((d) => d.field)
            .where((f) => f.isNotEmpty)
            .toSet();
        if (fields.isEmpty) return l10n.errValidation;
        return l10n.errValidationFields(fields.join(', '));

      case ApiErrorCodes.condoCodeInvalid:
        return l10n.errCondoCodeInvalid;

      case ApiErrorCodes.invalidCredentials:
        return l10n.errInvalidCredentials;

      case ApiErrorCodes.tokenExpired:
        return l10n.errTokenExpired;

      case ApiErrorCodes.unauthorized:
        return l10n.errUnauthorized;

      case ApiErrorCodes.roleNotAllowed:
        return l10n.errRoleNotAllowed;

      case ApiErrorCodes.accountNotVerified:
        return l10n.errAccountNotVerified;

      case ApiErrorCodes.accountSuspended:
        return l10n.errAccountSuspended;

      case ApiErrorCodes.passwordChangeRequired:
        return l10n.errPasswordChangeRequired;

      case ApiErrorCodes.forbidden:
        return l10n.errForbidden;

      case ApiErrorCodes.notFound:
        return l10n.errNotFound;

      case ApiErrorCodes.duplicateReference:
        return l10n.errDuplicateReference;

      case ApiErrorCodes.phoneAlreadyRegistered:
        return l10n.errPhoneAlreadyRegistered;

      case ApiErrorCodes.faydaAlreadyRegistered:
        return l10n.errFaydaAlreadyRegistered;

      case ApiErrorCodes.invalidState:
        return l10n.errInvalidState;

      case ApiErrorCodes.equbMinMembers:
        return l10n.errEqubMinMembers;

      case ApiErrorCodes.alreadyProcessed:
        return l10n.errAlreadyProcessed;

      case ApiErrorCodes.payloadTooLarge:
        return l10n.errPayloadTooLarge;

      case ApiErrorCodes.unsupportedMediaType:
        return l10n.errUnsupportedMediaType;

      case ApiErrorCodes.rateLimited:
        return l10n.errRateLimited;

      case ApiErrorCodes.internalError:
        return l10n.errInternal;

      case ApiErrorCodes.amountExceedsBalance:
        return l10n.errAmountExceedsBalance;

      default:
        return null;
    }
  }

  static String _messageForType(AppLocalizations l10n, AppException error) {
    if (error is TimeoutException) return l10n.errTimeout;
    if (error is NetworkException) return l10n.errNetwork;
    if (error is RequestCancelledException) return l10n.errCancelled;
    if (error is ConfigurationException) return l10n.errConfiguration;
    if (error is PayloadTooLargeException) return l10n.errPayloadTooLarge;
    if (error is UnsupportedMediaTypeException) {
      return l10n.errUnsupportedMediaType;
    }
    if (error is RateLimitedException) return l10n.errRateLimited;
    if (error is ValidationException) return l10n.errValidation;
    if (error is UnauthorizedException) return l10n.errUnauthorized;
    if (error is ForbiddenException) return l10n.errForbidden;
    if (error is NotFoundException) return l10n.errNotFound;
    if (error is ConflictException) return l10n.errInvalidState;
    if (error is ServerException) return l10n.errInternal;
    return l10n.errUnknown;
  }
}