/// API configuration constants aligned with Smart Condominium API Integration
/// Contract v1.1 (Sections 5.1, 7.1, 7.3, 12.1).
class ApiConstants {
  ApiConstants._();

  /// Documented local development API origin.
  static const String localBaseOrigin = 'http://localhost:4000';

  /// Documented REST API base path.
  static const String defaultApiBasePath = '/api/v1';

  /// Documented Socket.IO path.
  static const String socketPath = '/socket.io';

  /// Flutter resident client identifier.
  static const String clientAppId = 'flutter-resident';

  /// Base origin configured through --dart-define.
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: localBaseOrigin,
  );

  /// REST API base path configured through --dart-define.
  static const String apiBasePath = String.fromEnvironment(
    'API_BASE_PATH',
    defaultValue: defaultApiBasePath,
  );

  /// Optional explicit Socket.IO origin override.
  static const String socketUrl = String.fromEnvironment(
    'SOCKET_URL',
    defaultValue: '',
  );

  static const String headerAuthorization = 'Authorization';
  static const String headerClientApp = 'X-Client-App';
  static const String headerAcceptLanguage = 'Accept-Language';
  static const String headerIdempotencyKey = 'Idempotency-Key';

  /// Authentication paths that do not require Authorization.
  static const List<String> unauthenticatedAuthPaths = [
    '/auth/login',
    '/auth/register',
    '/auth/refresh',
  ];

  static const String authRefreshPath = '/auth/refresh';
  static const String publicPathPrefix = '/public';

  /// Resolved REST API base URL.
  ///
  /// Always ends with '/' so relative endpoint paths are joined correctly.
  static String get resolvedBaseUrl => resolveBaseUrl(baseUrl, apiBasePath);

  /// Resolved Socket.IO origin.
  static String get resolvedSocketOrigin =>
      resolveSocketOrigin(socketUrlOverride: socketUrl, apiBaseUrl: baseUrl);

  /// Combines origin and API path.
  ///
  /// Ensures the final URL ends with '/'.
  static String resolveBaseUrl(String origin, String basePath) {
    final trimmedOrigin = origin.trim();

    if (trimmedOrigin.isEmpty) {
      return '';
    }

    final normalizedOrigin = trimmedOrigin.endsWith('/')
        ? trimmedOrigin.substring(0, trimmedOrigin.length - 1)
        : trimmedOrigin;

    final trimmedPath = basePath.trim();

    if (trimmedPath.isEmpty || trimmedPath == '/') {
      return '$normalizedOrigin/';
    }

    final normalizedPath = trimmedPath.startsWith('/')
        ? trimmedPath
        : '/$trimmedPath';

    final combined = normalizedOrigin.endsWith(normalizedPath)
        ? normalizedOrigin
        : '$normalizedOrigin$normalizedPath';

    return '$combined/';
  }

  /// Resolves the Socket.IO origin without the REST API path.
  static String resolveSocketOrigin({
    required String socketUrlOverride,
    required String apiBaseUrl,
    String basePath = defaultApiBasePath,
  }) {
    final explicit = socketUrlOverride.trim();

    if (explicit.isNotEmpty) {
      return explicit.endsWith('/')
          ? explicit.substring(0, explicit.length - 1)
          : explicit;
    }

    final trimmedApi = apiBaseUrl.trim();

    if (trimmedApi.isEmpty) {
      return '';
    }

    var normalized = trimmedApi.endsWith('/')
        ? trimmedApi.substring(0, trimmedApi.length - 1)
        : trimmedApi;

    final normalizedPath = basePath.startsWith('/') ? basePath : '/$basePath';

    if (normalized.endsWith(normalizedPath)) {
      normalized = normalized.substring(
        0,
        normalized.length - normalizedPath.length,
      );
    }

    return normalized;
  }

  /// Extracts the route path relative to API base path.
  static String normalizeRequestPath(String rawPath) {
    final uri = Uri.tryParse(rawPath);
    var path = uri?.path ?? rawPath;

    if (!path.startsWith('/')) {
      path = '/$path';
    }

    final basePrefix = apiBasePath.startsWith('/')
        ? apiBasePath
        : '/$apiBasePath';

    if (basePrefix.isNotEmpty &&
        basePrefix != '/' &&
        (path == basePrefix || path.startsWith('$basePrefix/'))) {
      path = path.substring(basePrefix.length);

      if (path.isEmpty) {
        path = '/';
      }
    }

    return path;
  }

  /// Checks whether a request is public or unauthenticated.
  static bool isPublicOrUnauthenticatedPath(String rawPath) {
    final path = normalizeRequestPath(rawPath);

    if (path == publicPathPrefix || path.startsWith('$publicPathPrefix/')) {
      return true;
    }

    return unauthenticatedAuthPaths.contains(path);
  }

  /// Checks whether a POST request requires Idempotency-Key.
  static bool requiresIdempotencyKey(String method, String rawPath) {
    if (method.toUpperCase() != 'POST') {
      return false;
    }

    final path = normalizeRequestPath(rawPath);

    if (path == '/payments') {
      return true;
    }

    if (_equbJoinRequestPattern.hasMatch(path)) {
      return true;
    }

    if (_iddirClaimPattern.hasMatch(path)) {
      return true;
    }

    return false;
  }

  static final RegExp _equbJoinRequestPattern = RegExp(
    r'^/equbs/[^/]+/join-requests$',
  );

  static final RegExp _iddirClaimPattern = RegExp(r'^/iddirs/[^/]+/claims$');

  static const Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
    headerClientApp: clientAppId,
  };
}
