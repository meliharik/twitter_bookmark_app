import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:twitter_bookmark_app/core/error/exceptions.dart';
import 'package:twitter_bookmark_app/core/error/failures.dart';
import 'package:twitter_bookmark_app/core/storage/token_storage.dart';
import 'package:twitter_bookmark_app/data/datasources/auth_remote_data_source.dart';
import 'package:twitter_bookmark_app/data/models/auth_response_model.dart';
import 'package:twitter_bookmark_app/data/repositories/auth_repository_impl.dart';

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}

class MockTokenStorage extends Mock implements TokenStorage {}

void main() {
  late AuthRepositoryImpl repository;
  late MockAuthRemoteDataSource mockRemoteDataSource;
  late MockTokenStorage mockTokenStorage;

  setUp(() {
    mockRemoteDataSource = MockAuthRemoteDataSource();
    mockTokenStorage = MockTokenStorage();
    repository = AuthRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      tokenStorage: mockTokenStorage,
    );
  });

  group('signIn', () {
    const tEmail = 'test@example.com';
    const tPassword = 'password123';
    const tAuthResponse = AuthResponseModel(
      token: 'test_token',
      profilePictureUrl: null,
      isAdmin: false,
      twitterConnected: false,
    );

    test('should return AuthResponseEntity when sign in is successful',
        () async {
      // arrange
      when(() => mockRemoteDataSource.signIn(
            email: any(named: 'email'),
            password: any(named: 'password'),
          )).thenAnswer((_) async => tAuthResponse);
      when(() => mockTokenStorage.saveLoginData(
            token: any(named: 'token'),
            profilePictureUrl: any(named: 'profilePictureUrl'),
            isAdmin: any(named: 'isAdmin'),
            twitterConnected: any(named: 'twitterConnected'),
          )).thenAnswer((_) async => {});

      // act
      final result = await repository.signIn(
        email: tEmail,
        password: tPassword,
      );

      // assert
      expect(result, const Right(tAuthResponse));
      verify(() => mockRemoteDataSource.signIn(
            email: tEmail,
            password: tPassword,
          )).called(1);
      verify(() => mockTokenStorage.saveLoginData(
            token: tAuthResponse.token,
            profilePictureUrl: tAuthResponse.profilePictureUrl,
            isAdmin: tAuthResponse.isAdmin,
            twitterConnected: tAuthResponse.twitterConnected,
          )).called(1);
    });

    test('should return UnauthorizedFailure when credentials are invalid',
        () async {
      // arrange
      when(() => mockRemoteDataSource.signIn(
            email: any(named: 'email'),
            password: any(named: 'password'),
          )).thenThrow(const UnauthorizedException(
        message: 'Invalid credentials',
      ));

      // act
      final result = await repository.signIn(
        email: tEmail,
        password: tPassword,
      );

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<UnauthorizedFailure>()),
        (_) => fail('Should return failure'),
      );
      verify(() => mockRemoteDataSource.signIn(
            email: tEmail,
            password: tPassword,
          )).called(1);
      verifyNever(() => mockTokenStorage.saveLoginData(
            token: any(named: 'token'),
            profilePictureUrl: any(named: 'profilePictureUrl'),
            isAdmin: any(named: 'isAdmin'),
            twitterConnected: any(named: 'twitterConnected'),
          ));
    });
  });
}
