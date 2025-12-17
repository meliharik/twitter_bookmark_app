import 'package:fpdart/fpdart.dart';
import '../../core/error/failures.dart';
import '../entities/user_entity.dart';

/// Repository interface for user operations
abstract class UserRepository {
  /// Get current authenticated user
  Future<Either<Failure, UserEntity>> getCurrentUser();
}
