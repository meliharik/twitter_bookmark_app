/// Base exception class for the application
class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException({
    required this.message,
    this.statusCode,
  });

  @override
  String toString() => 'AppException: $message (Status: $statusCode)';
}

/// Exception thrown when there is a server error
class ServerException extends AppException {
  const ServerException({
    required super.message,
    super.statusCode,
  });

  @override
  String toString() => 'ServerException: $message (Status: $statusCode)';
}

/// Exception thrown when there is a network connectivity issue
class NetworkException extends AppException {
  const NetworkException({
    super.message = 'Network error. Please check your connection.',
  });

  @override
  String toString() => 'NetworkException: $message';
}

/// Exception thrown when there is a cache/local storage issue
class CacheException extends AppException {
  const CacheException({
    super.message = 'Failed to load local data.',
  });

  @override
  String toString() => 'CacheException: $message';
}

/// Exception thrown when authentication fails
class AuthException extends AppException {
  const AuthException({
    required super.message,
    super.statusCode,
  });

  @override
  String toString() => 'AuthException: $message (Status: $statusCode)';
}

/// Exception thrown when validation fails
class ValidationException extends AppException {
  const ValidationException({
    required super.message,
  });

  @override
  String toString() => 'ValidationException: $message';
}

/// Exception thrown for unauthorized access
class UnauthorizedException extends AppException {
  const UnauthorizedException({
    super.message = 'Session expired. Please login again.',
    super.statusCode = 401,
  });

  @override
  String toString() => 'UnauthorizedException: $message';
}

/// Exception thrown when resource is not found
class NotFoundException extends AppException {
  const NotFoundException({
    super.message = 'Resource not found.',
    super.statusCode = 404,
  });

  @override
  String toString() => 'NotFoundException: $message';
}

/// Exception thrown when user is forbidden from accessing resource
class ForbiddenException extends AppException {
  const ForbiddenException({
    super.message = 'You do not have permission to access this resource.',
    super.statusCode = 403,
  });

  @override
  String toString() => 'ForbiddenException: $message';
}
