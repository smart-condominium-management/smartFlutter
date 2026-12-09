/// Field-level validation error entry from `error.details` (Contract Section 5.5).
class ValidationErrorDetail {
  const ValidationErrorDetail({required this.field, required this.issue});

  factory ValidationErrorDetail.fromJson(Map<String, dynamic> json) {
    return ValidationErrorDetail(
      field: (json['field'] ?? '').toString(),
      issue: (json['issue'] ?? '').toString(),
    );
  }

  final String field;
  final String issue;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ValidationErrorDetail &&
          runtimeType == other.runtimeType &&
          field == other.field &&
          issue == other.issue;

  @override
  int get hashCode => Object.hash(field, issue);

  @override
  String toString() => 'ValidationErrorDetail(field: $field, issue: $issue)';
}

/// Typed exceptions thrown by core infrastructure layers (network, storage, etc.).
///
/// Per Contract Section 5.5, [developerMessage] (from `error.message`) is for
/// diagnostics/logging only and must never be displayed directly to end users.
/// Use [errorCode] with [AppErrorLocalizer] for user-facing messages.
sealed class AppException implements Exception {
  const AppException(
    this.developerMessage, {
    this.errorCode,
    this.details = const [],
    this.statusCode,
    this.data,
    this.cause,
  });

  final String developerMessage;
  final String? errorCode;
  final List<ValidationErrorDetail> details;
  final int? statusCode;
  final Object? data;
  final Object? cause;

  @override
  String toString() =>
      '$runtimeType(errorCode: $errorCode, statusCode: $statusCode, '
      'details: ${details.length})';
}

final class NetworkException extends AppException {
  const NetworkException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}

final class TimeoutException extends AppException {
  const TimeoutException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}

final class ValidationException extends AppException {
  const ValidationException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}

final class ForbiddenException extends AppException {
  const ForbiddenException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}

final class NotFoundException extends AppException {
  const NotFoundException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}

final class ConflictException extends AppException {
  const ConflictException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}

final class PayloadTooLargeException extends AppException {
  const PayloadTooLargeException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}

final class UnsupportedMediaTypeException extends AppException {
  const UnsupportedMediaTypeException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}

final class RateLimitedException extends AppException {
  const RateLimitedException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}

final class ServerException extends AppException {
  const ServerException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}

final class RequestCancelledException extends AppException {
  const RequestCancelledException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}

final class StorageException extends AppException {
  const StorageException(super.developerMessage, {super.cause});
}

final class ConfigurationException extends AppException {
  const ConfigurationException(super.developerMessage, {super.cause});
}

final class UnknownAppException extends AppException {
  const UnknownAppException(
    super.developerMessage, {
    super.errorCode,
    super.details,
    super.statusCode,
    super.data,
    super.cause,
  });
}
