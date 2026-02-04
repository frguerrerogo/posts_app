/// Base exception class for all app exceptions
abstract class AppException implements Exception {
  AppException({required this.message});

  final String message;

  @override
  String toString() => message;
}

/// Exception thrown when network operation fails
class NetworkException extends AppException {
  NetworkException({required super.message, this.statusCode});

  /// HTTP status code if available
  final int? statusCode;
}

/// Exception thrown when request timeout occurs
class TimeoutException extends AppException {
  TimeoutException({required super.message});
}

/// Exception thrown when parsing JSON fails
class ParseException extends AppException {
  ParseException({required super.message});
}

/// Exception thrown for generic API errors
class ApiException extends AppException {
  ApiException({required super.message});
}
