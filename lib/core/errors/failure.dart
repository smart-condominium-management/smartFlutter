import 'app_exception.dart';

/// Domain-level failure value type mapped from [AppException]s.
///
/// Carries [errorCode] and [details] so UI layers resolve localized messages
/// via [AppErrorLocalizer] rather than showing backend `error.message`.
class Failure {
  const Failure({
    this.errorCode,
    this.details = const [],
    this.statusCode,
    this.cause,
  });

  factory Failure.fromException(AppException exception) {
    return Failure(
      errorCode: exception.errorCode,
      details: exception.details,
      statusCode: exception.statusCode,
      cause: exception,
    );
  }

  final String? errorCode;
  final List<ValidationErrorDetail> details;
  final int? statusCode;
  final Object? cause;

  @override
  String toString() =>
      'Failure(errorCode: $errorCode, statusCode: $statusCode)';
}
