/// Mirrors the server error format {code, message, details, traceId}.
class AppException implements Exception {
  const AppException(this.code, this.message, {this.traceId});

  final String code;
  final String message;
  final String? traceId;

  @override
  String toString() => '$code: $message';
}
