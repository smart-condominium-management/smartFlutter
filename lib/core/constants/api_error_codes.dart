/// Documented backend error codes (Contract v1.2 Section 20), plus
/// `AMOUNT_EXCEEDS_BALANCE` returned by the deployed backend on `POST /payments`.
class ApiErrorCodes {
  ApiErrorCodes._();

  // 400
  static const String validationError = 'VALIDATION_ERROR';
  static const String condoCodeInvalid = 'CONDO_CODE_INVALID';
  static const String amountExceedsBalance = 'AMOUNT_EXCEEDS_BALANCE';

  // 401
  static const String invalidCredentials = 'INVALID_CREDENTIALS';
  static const String unauthorized = 'UNAUTHORIZED';
  static const String tokenExpired = 'TOKEN_EXPIRED';

  // 403
  static const String roleNotAllowed = 'ROLE_NOT_ALLOWED';
  static const String accountNotVerified = 'ACCOUNT_NOT_VERIFIED';
  static const String accountSuspended = 'ACCOUNT_SUSPENDED';
  static const String passwordChangeRequired = 'PASSWORD_CHANGE_REQUIRED';
  static const String forbidden = 'FORBIDDEN';

  // 404
  static const String notFound = 'NOT_FOUND';

  // 409
  static const String duplicateReference = 'DUPLICATE_REFERENCE';
  static const String phoneAlreadyRegistered = 'PHONE_ALREADY_REGISTERED';
  static const String faydaAlreadyRegistered = 'FAYDA_ALREADY_REGISTERED';
  static const String invalidState = 'INVALID_STATE';
  static const String equbMinMembers = 'EQUB_MIN_MEMBERS';
  static const String alreadyProcessed = 'ALREADY_PROCESSED';

  // 413 / 415
  static const String payloadTooLarge = 'PAYLOAD_TOO_LARGE';
  static const String unsupportedMediaType = 'UNSUPPORTED_MEDIA_TYPE';

  // 429
  static const String rateLimited = 'RATE_LIMITED';

  // 500
  static const String internalError = 'INTERNAL_ERROR';
}