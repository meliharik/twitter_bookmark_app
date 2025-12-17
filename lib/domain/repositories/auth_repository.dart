import 'package:fpdart/fpdart.dart';
import '../../core/error/failures.dart';
import '../entities/auth_response_entity.dart';

/// Repository interface for authentication operations
abstract class AuthRepository {
  /// Sign up a new user
  Future<Either<Failure, String>> signUp({
    required String email,
    required String password,
    required String fullName,
    bool marketingEmails = false,
    bool productUpdates = false,
  });

  /// Verify email with verification code
  Future<Either<Failure, AuthResponseEntity>> verifyEmail({
    required String token,
    String? password,
  });

  /// Sign in with email and password
  Future<Either<Failure, AuthResponseEntity>> signIn({
    required String email,
    required String password,
  });

  /// Sign in with Google
  Future<Either<Failure, AuthResponseEntity>> signInWithGoogle({
    required String googleToken,
  });

  /// Sign out the current user
  Future<Either<Failure, void>> signOut();

  /// Check if user is authenticated
  Future<bool> isAuthenticated();
}
