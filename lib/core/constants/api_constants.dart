class ApiConstants {
  // Base URL
  static const String baseUrl = 'http://localhost:8080/api';

  // Auth Endpoints
  static const String signUp = '/auth/signup';
  static const String signIn = '/auth/signin';
  static const String verify = '/auth/verify';
  static const String googleAuth = '/auth/google';

  // Bookmark Endpoints
  static const String bookmarks = '/bookmarks';
  static const String syncBookmarks = '/bookmarks/sync';
  static String bookmarkDetails(String id) => '/bookmarks/$id';
  static String updateBookmarkCategory(String id) => '/bookmarks/$id/category';
  static String deleteBookmark(String id) => '/bookmarks/$id';

  // Category Endpoints
  static const String categories = '/bookmarks/categories';

  // User Endpoints
  static const String currentUser = '/users/me';

  // Headers
  static const String authorization = 'Authorization';
  static const String contentType = 'Content-Type';
  static const String applicationJson = 'application/json';

  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userIdKey = 'user_id';
  static const String profilePictureKey = 'profile_picture';
  static const String isAdminKey = 'is_admin';
  static const String twitterConnectedKey = 'twitter_connected';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
