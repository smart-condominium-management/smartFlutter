/// A structured validation detail from `{ error: { details: [...] } }`.
class ValidationErrorDetail {
  const ValidationErrorDetail({
    required this.field,
    required this.issue,
  });

  final String field;
  final String issue;

  factory ValidationErrorDetail.fromJson(Map<String, dynamic> json) {
    return ValidationErrorDetail(
      field: json['field']?.toString() ?? '',
      issue: json['issue']?.toString() ?? '',
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ValidationErrorDetail &&
        other.field == field &&
        other.issue == issue;
  }

  @override
  int get hashCode => Object.hash(field, issue);

  @override
  String toString() => 'ValidationErrorDetail(field: $field, issue: $issue)';
}

/// Base type for all client-side mapped API errors.
abstract class AppException implements Exception {
  const AppException(
    this.developerMessage, {
    this.errorCode,
    this.details = const [],
    this.statusCode,
    this.data,
    this.cause,
  });

  /// Developer-facing text from `error.message`. Never display directly.
  final String developerMessage;

  /// Documented backend `error.code` (Section 20).
  final String? errorCode;

  /// Documented `error.details` entries (Section 5.5).
  final List<ValidationErrorDetail> details;

  final int? statusCode;
  final Object? data;
  final Object? cause;

  /// Short code used for `Reference: CODE` lines in dialogs.
  String get referenceCode => errorCode ?? runtimeTypeName;

  String get runtimeTypeName => 'UNKNOWN';

  @override
  String toString() {
    final code = errorCode;
    final status = statusCode;
    final buffer = StringBuffer(runtimeTypeName);
    if (code != null) buffer.write('[$code]');
    if (status != null) buffer.write('($status)');
    buffer.write(': $developerMessage');
    return buffer.toString();
  }
}

class ValidationException extends AppException {
  const ValidationException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'VALIDATION';
}

class UnauthorizedException extends AppException {
  const UnauthorizedException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'UNAUTHORIZED';
}

class ForbiddenException extends AppException {
  const ForbiddenException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'FORBIDDEN';
}

class NotFoundException extends AppException {
  const NotFoundException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'NOT_FOUND';
}

class ConflictException extends AppException {
  const ConflictException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'CONFLICT';
}

class PayloadTooLargeException extends AppException {
  const PayloadTooLargeException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'PAYLOAD_TOO_LARGE';
}

class UnsupportedMediaTypeException extends AppException {
  const UnsupportedMediaTypeException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'UNSUPPORTED_MEDIA_TYPE';
}

class RateLimitedException extends AppException {
  const RateLimitedException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'RATE_LIMITED';
}

class ServerException extends AppException {
  const ServerException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'SERVER';
}

class TimeoutException extends AppException {
  const TimeoutException(
    super.developerMessage, {
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'TIMEOUT';
}

class NetworkException extends AppException {
  const NetworkException(
    super.developerMessage, {
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'NETWORK';
}

class RequestCancelledException extends AppException {
  const RequestCancelledException(
    super.developerMessage, {
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'CANCELLED';
}

class ConfigurationException extends AppException {
  const ConfigurationException(super.developerMessage);

  @override
  String get runtimeTypeName => 'CONFIGURATION';
}

class UnknownAppException extends AppException {
  const UnknownAppException(
    super.developerMessage, {
    super.statusCode,
    super.data,
    super.cause,
  });

  @override
  String get runtimeTypeName => 'UNKNOWN';
}

/// Local secure-storage failure (flutter_secure_storage read/write/delete).
class StorageException extends AppException {
  const StorageException(
    super.developerMessage, {
    super.cause,
  });

  @override
  String get runtimeTypeName => 'STORAGE';
}