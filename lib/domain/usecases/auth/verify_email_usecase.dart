import 'package:fpdart/fpdart.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../entities/auth_response_entity.dart';
import '../../repositories/auth_repository.dart';
import '../usecase.dart';

class VerifyEmailUseCase implements UseCase<AuthResponseEntity, VerifyEmailParams> {
  final AuthRepository repository;

  VerifyEmailUseCase(this.repository);

  @override
  Future<Either<Failure, AuthResponseEntity>> call(VerifyEmailParams params) async {
    return await repository.verifyEmail(
      token: params.token,
      password: params.password,
    );
  }
}

class VerifyEmailParams extends Equatable {
  final String token;
  final String? password;

  const VerifyEmailParams({
    required this.token,
    this.password,
  });

  @override
  List<Object?> get props => [token, password];
}
