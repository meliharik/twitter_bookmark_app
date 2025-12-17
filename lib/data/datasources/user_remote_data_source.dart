import '../../core/constants/api_constants.dart';
import '../../core/error/exceptions.dart';
import '../../core/network/dio_client.dart';
import '../models/user_model.dart';

/// Remote data source for user operations
abstract class UserRemoteDataSource {
  Future<UserModel> getCurrentUser();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final DioClient client;

  UserRemoteDataSourceImpl({required this.client});

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await client.get(
        ApiConstants.currentUser,
      );

      if (response.data is! Map<String, dynamic>) {
        throw const ServerException(
          message: 'Invalid response from server',
        );
      }

      return UserModel.fromJson(response.data);
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException(
        message: 'Failed to fetch user details. Please try again.',
      );
    }
  }
}
