/// Backend error codes documented in Contract Section 20.
class ApiErrorCodes {
  ApiErrorCodes._();

  static const String validationError = 'VALIDATION_ERROR';
  static const String condoCodeInvalid = 'CONDO_CODE_INVALID';
  static const String invalidCredentials = 'INVALID_CREDENTIALS';
  static const String unauthorized = 'UNAUTHORIZED';
  static const String tokenExpired = 'TOKEN_EXPIRED';
  static const String roleNotAllowed = 'ROLE_NOT_ALLOWED';
  static const String accountNotVerified = 'ACCOUNT_NOT_VERIFIED';
  static const String accountSuspended = 'ACCOUNT_SUSPENDED';
  static const String passwordChangeRequired = 'PASSWORD_CHANGE_REQUIRED';
  static const String forbidden = 'FORBIDDEN';
  static const String notFound = 'NOT_FOUND';
  static const String duplicateReference = 'DUPLICATE_REFERENCE';
  static const String phoneAlreadyRegistered = 'PHONE_ALREADY_REGISTERED';
  static const String faydaAlreadyRegistered = 'FAYDA_ALREADY_REGISTERED';
  static const String invalidState = 'INVALID_STATE';
  static const String equbMinMembers = 'EQUB_MIN_MEMBERS';
  static const String alreadyProcessed = 'ALREADY_PROCESSED';
  static const String payloadTooLarge = 'PAYLOAD_TOO_LARGE';
  static const String unsupportedMediaType = 'UNSUPPORTED_MEDIA_TYPE';
  static const String rateLimited = 'RATE_LIMITED';
  static const String internalError = 'INTERNAL_ERROR';
}
