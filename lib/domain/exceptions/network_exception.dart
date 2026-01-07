class NetworkException implements Exception {
  final String message;
  final String statusMessage;
  final int statusCode;

  NetworkException({
    required this.message,
    required this.statusMessage,
    required this.statusCode,
  });

  @override
  String toString() =>
      "Network Error Exception: An error occured with status-code: $statusCode, status-message: $statusMessage";
}
