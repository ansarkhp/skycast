class AppException implements Exception {
  AppException(this._message, this._prefix);
  final String _message;
  final String _prefix;

  // Only the message is user-facing (usually the API's `message` field).
  // [_prefix] tags the source, e.g. a repository name, and must never be
  // shown in alerts, so it is left out of [toString].
  @override
  String toString() => _message;
}

/// Thrown when a request could not reach the server.
///
/// Kept as a subtype of [AppException] for backwards compatibility, but allows
/// callers to distinguish connectivity problems from responses that the server
/// actually rejected. Offline-capable flows (for example PIN login) use this to
/// fall back to locally cached data instead of reporting invalid credentials.
class NetworkException extends AppException {
  NetworkException(String message) : super(message, 'network error');
}

/// Plain-language messages for request failures that never produced an API
/// error message of their own. These are shown to cashiers as-is, so they
/// must not contain technical details (hostnames, Dio/socket text, status
/// codes). The raw error is logged to Sentry where the request fails.
abstract final class NetworkErrorMessages {
  static const noInternet =
      'No internet connection. Please check your internet and try again.';
  static const timeout =
      'The server is taking too long to respond. Please check your internet '
      'and try again.';
  static const notFound = 'The requested information could not be found.';
  static const sessionExpired =
      'Your session has expired. Please log in again.';
  static const serverError =
      'Something went wrong on the server. Please try again.';
  static const cancelled = 'The request was cancelled.';
  static const unknown = 'Something went wrong. Please try again.';
}

List<String> ignoreErrors = [
  'Request timeout',
  NetworkErrorMessages.notFound,
  'Session expired',
  'Network error',
  'Request cancelled',
  'Internet connection issue',
];
