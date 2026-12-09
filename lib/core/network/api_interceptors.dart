import 'dart:async';

import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

import '../constants/api_constants.dart';
import '../constants/api_error_codes.dart';
import '../constants/storage_keys.dart';
import '../errors/app_exception.dart';
import '../storage/secure_storage_service.dart';

typedef LanguageCodeReader = String Function();
typedef SessionCallback = FutureOr<void> Function();
typedef TokenRefreshedCallback = FutureOr<void> Function(String newAccessToken);
typedef IdempotencyKeyGenerator = String Function();

/// Parsed payload from the documented backend error format (Section 5.5).
class ParsedApiError {
  const ParsedApiError({
    this.code,
    this.developerMessage,
    this.details = const [],
  });

  final String? code;
  final String? developerMessage;
  final List<ValidationErrorDetail> details;
}

/// Attaches standard contract headers (`X-Client-App`, `Accept-Language`,
/// `Idempotency-Key` on documented `POST` operations) and ensures multipart
/// `FormData` requests do not force `application/json` (Sections 5.1 & 11).
class HeadersInterceptor extends Interceptor {
  HeadersInterceptor({
    required this.readLanguageCode,
    IdempotencyKeyGenerator? generateIdempotencyKey,
  }) : _generateIdempotencyKey = generateIdempotencyKey ?? _defaultUuidV4;

  static const Uuid _uuid = Uuid();
  final LanguageCodeReader readLanguageCode;
  final IdempotencyKeyGenerator _generateIdempotencyKey;

  static String _defaultUuidV4() => _uuid.v4();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers.putIfAbsent(
      ApiConstants.headerClientApp,
      () => ApiConstants.clientAppId,
    );

    final lang = readLanguageCode();
    if (lang.isNotEmpty) {
      options.headers.putIfAbsent(
        ApiConstants.headerAcceptLanguage,
        () => lang,
      );
    }

    if (ApiConstants.requiresIdempotencyKey(options.method, options.path)) {
      options.headers.putIfAbsent(
        ApiConstants.headerIdempotencyKey,
        _generateIdempotencyKey,
      );
    }

    if (options.data is FormData) {
      // Allow Dio to set `multipart/form-data; boundary=...` instead of JSON.
      if (options.contentType == Headers.jsonContentType) {
        options.contentType = null;
      }
      final existingContentType = options.headers[Headers.contentTypeHeader]
          ?.toString();
      if (existingContentType == Headers.jsonContentType) {
        options.headers.remove(Headers.contentTypeHeader);
      }
    } else if (options.data != null && options.contentType == null) {
      options.contentType = Headers.jsonContentType;
    }

    handler.next(options);
  }
}

/// Attaches `Authorization: Bearer <accessToken>` on authenticated endpoints
/// and performs single-flight refresh-token rotation on `401 TOKEN_EXPIRED`
/// (Contract Sections 5.1, 7.3, 7.4, 20).
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.secureStorage,
    required this.dio,
    this.refreshDio,
    this.readLanguageCode,
    this.onTokensRefreshed,
    this.onSessionExpired,
    this.onPasswordChangeRequired,
    this.onAccountNotVerified,
    this.onAccountSuspended,
  });

  static const String _retriedExtraKey = '_retriedAfterRefresh';

  final SecureStorageService secureStorage;
  final Dio dio;
  final Dio? refreshDio;
  final LanguageCodeReader? readLanguageCode;
  final TokenRefreshedCallback? onTokensRefreshed;
  final SessionCallback? onSessionExpired;
  final SessionCallback? onPasswordChangeRequired;
  final SessionCallback? onAccountNotVerified;
  final SessionCallback? onAccountSuspended;

  Future<String?>? _refreshInFlight;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (ApiConstants.isPublicOrUnauthenticatedPath(options.path)) {
      options.headers.remove(ApiConstants.headerAuthorization);
      handler.next(options);
      return;
    }

    // Preserve freshly rotated token if this is already a single retry.
    if (options.extra[_retriedExtraKey] == true &&
        options.headers.containsKey(ApiConstants.headerAuthorization)) {
      handler.next(options);
      return;
    }

    final token = await secureStorage.read(StorageKeys.accessToken);
    if (token != null && token.isNotEmpty) {
      options.headers[ApiConstants.headerAuthorization] = 'Bearer $token';
    } else {
      options.headers.remove(ApiConstants.headerAuthorization);
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode;
    final parsed = ErrorMappingInterceptor.parseErrorPayload(
      err.response?.data,
    );
    final errorCode = parsed.code;

    if (statusCode == 401 &&
        errorCode == ApiErrorCodes.tokenExpired &&
        !ApiConstants.isPublicOrUnauthenticatedPath(err.requestOptions.path)) {
      if (err.requestOptions.extra[_retriedExtraKey] == true) {
        await _clearSession();
        handler.next(err);
        return;
      }

      try {
        final newAccessToken = await _refreshTokensSingleFlight();
        if (newAccessToken == null || newAccessToken.isEmpty) {
          await _clearSession();
          handler.next(err);
          return;
        }

        final retryHeaders = Map<String, dynamic>.from(
          err.requestOptions.headers,
        )..[ApiConstants.headerAuthorization] = 'Bearer $newAccessToken';

        final retryExtra = Map<String, dynamic>.from(err.requestOptions.extra)
          ..[_retriedExtraKey] = true;

        final retryOptions = err.requestOptions.copyWith(
          headers: retryHeaders,
          extra: retryExtra,
        );

        final response = await dio.fetch<dynamic>(retryOptions);
        handler.resolve(response);
        return;
      } on DioException catch (retryOrRefreshError) {
        final retryStatus = retryOrRefreshError.response?.statusCode;
        final retryCode = ErrorMappingInterceptor.parseErrorPayload(
          retryOrRefreshError.response?.data,
        ).code;
        if (retryStatus == 401 &&
            (retryCode == ApiErrorCodes.unauthorized ||
                retryCode == ApiErrorCodes.tokenExpired)) {
          await _clearSession();
        }
        handler.next(retryOrRefreshError);
        return;
      } catch (_) {
        await _clearSession();
        handler.next(err);
        return;
      }
    }

    if (statusCode == 401 && errorCode == ApiErrorCodes.unauthorized) {
      await _clearSession();
    } else if (statusCode == 403 &&
        errorCode == ApiErrorCodes.passwordChangeRequired) {
      await onPasswordChangeRequired?.call();
    } else if (statusCode == 403 &&
        errorCode == ApiErrorCodes.accountNotVerified) {
      await onAccountNotVerified?.call();
    } else if (statusCode == 403 &&
        errorCode == ApiErrorCodes.accountSuspended) {
      await onAccountSuspended?.call();
    }

    handler.next(err);
  }

  Future<String?> _refreshTokensSingleFlight() {
    final existing = _refreshInFlight;
    if (existing != null) {
      return existing;
    }

    final future = _performTokenRefresh();
    _refreshInFlight = future;
    future.whenComplete(() {
      if (identical(_refreshInFlight, future)) {
        _refreshInFlight = null;
      }
    });
    return future;
  }

  Future<String?> _performTokenRefresh() async {
    final refreshToken = await secureStorage.read(StorageKeys.refreshToken);
    if (refreshToken == null || refreshToken.isEmpty) {
      await _clearSession();
      return null;
    }

    final client = _buildRefreshDio();
    final lang = readLanguageCode?.call();
    final headers = <String, dynamic>{
      'Accept': 'application/json',
      ApiConstants.headerClientApp: ApiConstants.clientAppId,
      if (lang != null && lang.isNotEmpty)
        ApiConstants.headerAcceptLanguage: lang,
    };

    final response = await client.post<Map<String, dynamic>>(
      ApiConstants.authRefreshPath,
      data: {'refreshToken': refreshToken},
      options: Options(headers: headers, contentType: Headers.jsonContentType),
    );

    final body = response.data;
    final newAccessToken = body?['accessToken']?.toString();
    final newRefreshToken = body?['refreshToken']?.toString();

    if (newAccessToken == null ||
        newAccessToken.isEmpty ||
        newRefreshToken == null ||
        newRefreshToken.isEmpty) {
      await _clearSession();
      return null;
    }

    await secureStorage.write(
      key: StorageKeys.accessToken,
      value: newAccessToken,
    );
    await secureStorage.write(
      key: StorageKeys.refreshToken,
      value: newRefreshToken,
    );

    await onTokensRefreshed?.call(newAccessToken);
    return newAccessToken;
  }

  Dio _buildRefreshDio() {
    final explicit = refreshDio;
    if (explicit != null) {
      return explicit;
    }
    return Dio(
      BaseOptions(
        baseUrl: dio.options.baseUrl,
        connectTimeout: dio.options.connectTimeout,
        receiveTimeout: dio.options.receiveTimeout,
        sendTimeout: dio.options.sendTimeout,
        responseType: ResponseType.json,
      ),
    )..httpClientAdapter = dio.httpClientAdapter;
  }

  Future<void> _clearSession() async {
    await secureStorage.delete(StorageKeys.accessToken);
    await secureStorage.delete(StorageKeys.refreshToken);
    await onSessionExpired?.call();
  }
}

/// Converts [DioException] instances into typed [AppException] objects using
/// the documented `{ error: { code, message, details } }` format (Sections 5.5
/// & 20).
class ErrorMappingInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final mapped = mapDioException(err);
    handler.next(err.copyWith(error: mapped));
  }

  static AppException mapDioException(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return TimeoutException(
          'Request timed out.',
          statusCode: err.response?.statusCode,
          data: err.response?.data,
          cause: err,
        );
      case DioExceptionType.cancel:
        return RequestCancelledException(
          'Request was cancelled.',
          statusCode: err.response?.statusCode,
          data: err.response?.data,
          cause: err,
        );
      case DioExceptionType.connectionError:
        return NetworkException(
          'Network connection error.',
          statusCode: err.response?.statusCode,
          data: err.response?.data,
          cause: err,
        );
      case DioExceptionType.badCertificate:
        return NetworkException(
          'Invalid SSL/TLS certificate.',
          statusCode: err.response?.statusCode,
          data: err.response?.data,
          cause: err,
        );
      case DioExceptionType.badResponse:
        return _mapBadResponse(err);
      case DioExceptionType.unknown:
        return UnknownAppException(
          err.message ?? 'An unexpected network error occurred.',
          statusCode: err.response?.statusCode,
          data: err.response?.data,
          cause: err,
        );
    }
  }

  static AppException _mapBadResponse(DioException err) {
    final statusCode = err.response?.statusCode;
    final data = err.response?.data;
    final parsed = parseErrorPayload(data);
    final devMessage =
        parsed.developerMessage ??
        'HTTP ${statusCode ?? 'unknown'} (${parsed.code ?? 'NO_CODE'})';

    return switch (statusCode) {
      400 => ValidationException(
        devMessage,
        errorCode: parsed.code,
        details: parsed.details,
        statusCode: statusCode,
        data: data,
        cause: err,
      ),
      401 => UnauthorizedException(
        devMessage,
        errorCode: parsed.code,
        details: parsed.details,
        statusCode: statusCode,
        data: data,
        cause: err,
      ),
      403 => ForbiddenException(
        devMessage,
        errorCode: parsed.code,
        details: parsed.details,
        statusCode: statusCode,
        data: data,
        cause: err,
      ),
      404 => NotFoundException(
        devMessage,
        errorCode: parsed.code,
        details: parsed.details,
        statusCode: statusCode,
        data: data,
        cause: err,
      ),
      409 => ConflictException(
        devMessage,
        errorCode: parsed.code,
        details: parsed.details,
        statusCode: statusCode,
        data: data,
        cause: err,
      ),
      413 => PayloadTooLargeException(
        devMessage,
        errorCode: parsed.code,
        details: parsed.details,
        statusCode: statusCode,
        data: data,
        cause: err,
      ),
      415 => UnsupportedMediaTypeException(
        devMessage,
        errorCode: parsed.code,
        details: parsed.details,
        statusCode: statusCode,
        data: data,
        cause: err,
      ),
      429 => RateLimitedException(
        devMessage,
        errorCode: parsed.code,
        details: parsed.details,
        statusCode: statusCode,
        data: data,
        cause: err,
      ),
      _ => ServerException(
        devMessage,
        errorCode: parsed.code,
        details: parsed.details,
        statusCode: statusCode,
        data: data,
        cause: err,
      ),
    };
  }

  /// Parses `{ "error": { "code": "...", "message": "...", "details": [...] } }`.
  static ParsedApiError parseErrorPayload(Object? data) {
    if (data is! Map) {
      return const ParsedApiError();
    }

    final rawError = data['error'];
    if (rawError is! Map) {
      return const ParsedApiError();
    }

    final rawCode = rawError['code'];
    final code = rawCode is String && rawCode.trim().isNotEmpty
        ? rawCode.trim()
        : null;

    final rawMessage = rawError['message'];
    final developerMessage =
        rawMessage is String && rawMessage.trim().isNotEmpty
        ? rawMessage.trim()
        : null;

    final rawDetails = rawError['details'];
    final details = <ValidationErrorDetail>[];
    if (rawDetails is List) {
      for (final item in rawDetails) {
        if (item is Map<String, dynamic>) {
          details.add(ValidationErrorDetail.fromJson(item));
        } else if (item is Map) {
          details.add(
            ValidationErrorDetail.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }

    return ParsedApiError(
      code: code,
      developerMessage: developerMessage,
      details: details,
    );
  }
}
