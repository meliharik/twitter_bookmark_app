import 'package:fpdart/fpdart.dart';
import '../../core/error/failures.dart';

/// Base class for all use cases
abstract class UseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

/// Use case without parameters
abstract class NoParamsUseCase<T> {
  Future<Either<Failure, T>> call();
}
