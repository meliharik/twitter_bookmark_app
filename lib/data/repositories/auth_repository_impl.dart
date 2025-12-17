import 'package:fpdart/fpdart.dart';
import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../core/storage/token_storage.dart';
import '../../domain/entities/auth_response_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenStorage,
  });

  @override
  Future<Either<Failure, String>> signUp({
    required String email,
    required String password,
    required String fullName,
    bool marketingEmails = false,
    bool productUpdates = false,
  }) async {
    try {
      final message = await remoteDataSource.signUp(
        email: email,
        password: password,
        fullName: fullName,
        marketingEmails: marketingEmails,
        productUpdates: productUpdates,
      );
      return Right(message);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } on AppException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } catch (e) {
      return const Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, AuthResponseEntity>> verifyEmail({
    required String token,
    String? password,
  }) async {
    try {
      final response = await remoteDataSource.verifyEmail(
        token: token,
        password: password,
      );

      // Save login data if password was provided (auto-login)
      if (password != null) {
        await tokenStorage.saveLoginData(
          token: response.token,
          profilePictureUrl: response.profilePictureUrl,
          isAdmin: response.isAdmin,
          twitterConnected: response.twitterConnected,
        );
      }

      return Right(response);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } on AppException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } catch (e) {
      return const Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, AuthResponseEntity>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await remoteDataSource.signIn(
        email: email,
        password: password,
      );

      // Save login data
      await tokenStorage.saveLoginData(
        token: response.token,
        profilePictureUrl: response.profilePictureUrl,
        isAdmin: response.isAdmin,
        twitterConnected: response.twitterConnected,
      );

      return Right(response);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } on AppException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } catch (e) {
      return const Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, AuthResponseEntity>> signInWithGoogle({
    required String googleToken,
  }) async {
    try {
      final response = await remoteDataSource.signInWithGoogle(
        googleToken: googleToken,
      );

      // Save login data
      await tokenStorage.saveLoginData(
        token: response.token,
        profilePictureUrl: response.profilePictureUrl,
        isAdmin: response.isAdmin,
        twitterConnected: response.twitterConnected,
      );

      return Right(response);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } on AppException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } catch (e) {
      return const Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await tokenStorage.clearAll();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(
        message: 'Failed to clear user data: ${e.toString()}',
      ));
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    try {
      return await tokenStorage.hasToken();
    } catch (e) {
      return false;
    }
  }
}
