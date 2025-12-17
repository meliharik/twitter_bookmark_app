import 'package:fpdart/fpdart.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../repositories/auth_repository.dart';
import '../usecase.dart';

class SignUpUseCase implements UseCase<String, SignUpParams> {
  final AuthRepository repository;

  SignUpUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(SignUpParams params) async {
    return await repository.signUp(
      email: params.email,
      password: params.password,
      fullName: params.fullName,
      marketingEmails: params.marketingEmails,
      productUpdates: params.productUpdates,
    );
  }
}

class SignUpParams extends Equatable {
  final String email;
  final String password;
  final String fullName;
  final bool marketingEmails;
  final bool productUpdates;

  const SignUpParams({
    required this.email,
    required this.password,
    required this.fullName,
    this.marketingEmails = false,
    this.productUpdates = false,
  });

  @override
  List<Object?> get props => [
        email,
        password,
        fullName,
        marketingEmails,
        productUpdates,
      ];
}
