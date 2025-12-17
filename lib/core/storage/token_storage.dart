import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/api_constants.dart';

/// Secure storage for authentication tokens and user data
class TokenStorage {
  final FlutterSecureStorage _secureStorage;

  TokenStorage({
    FlutterSecureStorage? secureStorage,
  }) : _secureStorage = secureStorage ?? const FlutterSecureStorage();

  // Token Management
  Future<String?> getToken() async {
    return await _secureStorage.read(key: ApiConstants.tokenKey);
  }

  Future<void> saveToken(String token) async {
    await _secureStorage.write(
      key: ApiConstants.tokenKey,
      value: token,
    );
  }

  Future<void> deleteToken() async {
    await _secureStorage.delete(key: ApiConstants.tokenKey);
  }

  Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  // User ID
  Future<String?> getUserId() async {
    return await _secureStorage.read(key: ApiConstants.userIdKey);
  }

  Future<void> saveUserId(String userId) async {
    await _secureStorage.write(
      key: ApiConstants.userIdKey,
      value: userId,
    );
  }

  // Profile Picture URL
  Future<String?> getProfilePictureUrl() async {
    return await _secureStorage.read(key: ApiConstants.profilePictureKey);
  }

  Future<void> saveProfilePictureUrl(String url) async {
    await _secureStorage.write(
      key: ApiConstants.profilePictureKey,
      value: url,
    );
  }

  // Admin Status
  Future<bool> isAdmin() async {
    final value = await _secureStorage.read(key: ApiConstants.isAdminKey);
    return value == 'true';
  }

  Future<void> saveIsAdmin(bool isAdmin) async {
    await _secureStorage.write(
      key: ApiConstants.isAdminKey,
      value: isAdmin.toString(),
    );
  }

  // Twitter Connected Status
  Future<bool> isTwitterConnected() async {
    final value = await _secureStorage.read(key: ApiConstants.twitterConnectedKey);
    return value == 'true';
  }

  Future<void> saveTwitterConnected(bool connected) async {
    await _secureStorage.write(
      key: ApiConstants.twitterConnectedKey,
      value: connected.toString(),
    );
  }

  // Clear all data (logout)
  Future<void> clearAll() async {
    await _secureStorage.deleteAll();
  }

  // Save login response data
  Future<void> saveLoginData({
    required String token,
    String? profilePictureUrl,
    bool? isAdmin,
    bool? twitterConnected,
  }) async {
    await saveToken(token);
    if (profilePictureUrl != null) {
      await saveProfilePictureUrl(profilePictureUrl);
    }
    if (isAdmin != null) {
      await saveIsAdmin(isAdmin);
    }
    if (twitterConnected != null) {
      await saveTwitterConnected(twitterConnected);
    }
  }
}
