import 'package:equatable/equatable.dart';

/// Base class for all failures in the application
abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;

  const Failure({
    required this.message,
    this.statusCode,
  });

  @override
  List<Object?> get props => [message, statusCode];
}

/// Failure from server responses
class ServerFailure extends Failure {
  const ServerFailure({
    required super.message,
    super.statusCode,
  });
}

/// Failure from network connectivity issues
class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'Network error. Please check your connection.',
  });
}

/// Failure from cache/local storage
class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'Failed to load local data.',
  });
}

/// Failure from authentication issues
class AuthFailure extends Failure {
  const AuthFailure({
    required super.message,
    super.statusCode,
  });
}

/// Failure from validation errors
class ValidationFailure extends Failure {
  const ValidationFailure({
    required super.message,
  });
}

/// Failure from unknown/unexpected errors
class UnknownFailure extends Failure {
  const UnknownFailure({
    super.message = 'An unexpected error occurred.',
  });
}

/// Failure when resource is not found
class NotFoundFailure extends Failure {
  const NotFoundFailure({
    super.message = 'Resource not found.',
    super.statusCode = 404,
  });
}

/// Failure when user is not authorized
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({
    super.message = 'Session expired. Please login again.',
    super.statusCode = 401,
  });
}

/// Failure when user is forbidden from accessing resource
class ForbiddenFailure extends Failure {
  const ForbiddenFailure({
    super.message = 'You do not have permission to access this resource.',
    super.statusCode = 403,
  });
}
