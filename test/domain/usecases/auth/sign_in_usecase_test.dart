import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:twitter_bookmark_app/core/error/failures.dart';
import 'package:twitter_bookmark_app/domain/entities/auth_response_entity.dart';
import 'package:twitter_bookmark_app/domain/repositories/auth_repository.dart';
import 'package:twitter_bookmark_app/domain/usecases/auth/sign_in_usecase.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late SignInUseCase useCase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = SignInUseCase(mockRepository);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tAuthResponse = AuthResponseEntity(
    token: 'test_token',
    profilePictureUrl: null,
    isAdmin: false,
    twitterConnected: false,
  );

  test('should return AuthResponseEntity when sign in is successful', () async {
    // arrange
    when(() => mockRepository.signIn(
          email: any(named: 'email'),
          password: any(named: 'password'),
        )).thenAnswer((_) async => const Right(tAuthResponse));

    // act
    final result = await useCase.call(const SignInParams(
      email: tEmail,
      password: tPassword,
    ));

    // assert
    expect(result, const Right(tAuthResponse));
    verify(() => mockRepository.signIn(
          email: tEmail,
          password: tPassword,
        )).called(1);
  });

  test('should return UnauthorizedFailure when credentials are invalid',
      () async {
    // arrange
    const tFailure = UnauthorizedFailure(message: 'Invalid credentials');
    when(() => mockRepository.signIn(
          email: any(named: 'email'),
          password: any(named: 'password'),
        )).thenAnswer((_) async => const Left(tFailure));

    // act
    final result = await useCase.call(const SignInParams(
      email: tEmail,
      password: tPassword,
    ));

    // assert
    expect(result, const Left(tFailure));
    verify(() => mockRepository.signIn(
          email: tEmail,
          password: tPassword,
        )).called(1);
  });
}
