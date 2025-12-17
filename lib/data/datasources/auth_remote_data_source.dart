import '../../core/constants/api_constants.dart';
import '../../core/error/exceptions.dart';
import '../../core/network/dio_client.dart';
import '../models/auth_response_model.dart';

/// Remote data source for authentication operations
abstract class AuthRemoteDataSource {
  Future<String> signUp({
    required String email,
    required String password,
    required String fullName,
    bool marketingEmails = false,
    bool productUpdates = false,
  });

  Future<AuthResponseModel> verifyEmail({
    required String token,
    String? password,
  });

  Future<AuthResponseModel> signIn({
    required String email,
    required String password,
  });

  Future<AuthResponseModel> signInWithGoogle({
    required String googleToken,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient client;

  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<String> signUp({
    required String email,
    required String password,
    required String fullName,
    bool marketingEmails = false,
    bool productUpdates = false,
  }) async {
    try {
      final response = await client.post(
        ApiConstants.signUp,
        data: {
          'email': email,
          'password': password,
          'fullName': fullName,
          'marketingEmails': marketingEmails,
          'productUpdates': productUpdates,
        },
      );

      if (response.data is Map<String, dynamic>) {
        return response.data['message'] as String? ??
            'Account created! Please check your email for the verification code.';
      }

      return 'Account created! Please check your email for the verification code.';
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException(
        message: 'Failed to sign up. Please try again.',
      );
    }
  }

  @override
  Future<AuthResponseModel> verifyEmail({
    required String token,
    String? password,
  }) async {
    try {
      final response = await client.post(
        ApiConstants.verify,
        data: {
          'token': token,
          if (password != null) 'password': password,
        },
      );

      if (response.data is! Map<String, dynamic>) {
        throw const ServerException(
          message: 'Invalid response from server',
        );
      }

      return AuthResponseModel.fromJson(response.data);
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException(
        message: 'Failed to verify email. Please try again.',
      );
    }
  }

  @override
  Future<AuthResponseModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await client.post(
        ApiConstants.signIn,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.data is! Map<String, dynamic>) {
        throw const ServerException(
          message: 'Invalid response from server',
        );
      }

      return AuthResponseModel.fromJson(response.data);
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException(
        message: 'Failed to sign in. Please try again.',
      );
    }
  }

  @override
  Future<AuthResponseModel> signInWithGoogle({
    required String googleToken,
  }) async {
    try {
      final response = await client.post(
        ApiConstants.googleAuth,
        data: {
          'token': googleToken,
        },
      );

      if (response.data is! Map<String, dynamic>) {
        throw const ServerException(
          message: 'Invalid response from server',
        );
      }

      return AuthResponseModel.fromJson(response.data);
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException(
        message: 'Failed to sign in with Google. Please try again.',
      );
    }
  }
}
