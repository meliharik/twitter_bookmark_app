import '../../core/constants/api_constants.dart';
import '../../core/error/exceptions.dart';
import '../../core/network/dio_client.dart';
import '../models/bookmark_model.dart';
import '../models/paginated_response_model.dart';

/// Remote data source for bookmark operations
abstract class BookmarkRemoteDataSource {
  Future<PaginatedResponseModel<BookmarkModel>> getBookmarks({
    int page = 1,
    int size = 50,
    String? search,
    String? category,
  });

  Future<BookmarkModel> getBookmarkById(String id);

  Future<String> syncBookmarks(List<BookmarkModel> bookmarks);

  Future<BookmarkModel> updateBookmarkCategory({
    required String bookmarkId,
    required String category,
    String? categoryId,
  });

  Future<void> deleteBookmark(String id);

  Future<List<String>> getCategories();
}

class BookmarkRemoteDataSourceImpl implements BookmarkRemoteDataSource {
  final DioClient client;

  BookmarkRemoteDataSourceImpl({required this.client});

  @override
  Future<PaginatedResponseModel<BookmarkModel>> getBookmarks({
    int page = 1,
    int size = 50,
    String? search,
    String? category,
  }) async {
    try {
      final response = await client.get(
        ApiConstants.bookmarks,
        queryParameters: {
          'page': page,
          'size': size,
          if (search != null && search.isNotEmpty) 'search': search,
          if (category != null && category.isNotEmpty) 'categories': category,
        },
      );

      if (response.data is! Map<String, dynamic>) {
        throw const ServerException(
          message: 'Invalid response from server',
        );
      }

      final data = response.data as Map<String, dynamic>;

      // Extract bookmarks array
      final bookmarksJson = data['bookmarks'] as List<dynamic>? ?? [];
      final bookmarks = bookmarksJson
          .map((json) => BookmarkModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return PaginatedResponseModel<BookmarkModel>(
        items: bookmarks,
        currentPage: data['currentPage'] as int? ?? page,
        pageSize: data['pageSize'] as int? ?? size,
        totalElements: data['totalElements'] as int? ?? 0,
        totalPages: data['totalPages'] as int? ?? 0,
      );
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException(
        message: 'Failed to fetch bookmarks. Please try again.',
      );
    }
  }

  @override
  Future<BookmarkModel> getBookmarkById(String id) async {
    try {
      final response = await client.get(
        ApiConstants.bookmarkDetails(id),
      );

      if (response.data is! Map<String, dynamic>) {
        throw const ServerException(
          message: 'Invalid response from server',
        );
      }

      return BookmarkModel.fromJson(response.data);
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException(
        message: 'Failed to fetch bookmark details. Please try again.',
      );
    }
  }

  @override
  Future<String> syncBookmarks(List<BookmarkModel> bookmarks) async {
    try {
      final response = await client.post(
        ApiConstants.syncBookmarks,
        data: bookmarks.map((b) => b.toJson()).toList(),
      );

      if (response.data is String) {
        return response.data as String;
      }

      return 'Bookmarks synced successfully';
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException(
        message: 'Failed to sync bookmarks. Please try again.',
      );
    }
  }

  @override
  Future<BookmarkModel> updateBookmarkCategory({
    required String bookmarkId,
    required String category,
    String? categoryId,
  }) async {
    try {
      final response = await client.patch(
        ApiConstants.updateBookmarkCategory(bookmarkId),
        data: {
          'category': category,
          if (categoryId != null) 'categoryId': categoryId,
        },
      );

      if (response.data is! Map<String, dynamic>) {
        throw const ServerException(
          message: 'Invalid response from server',
        );
      }

      return BookmarkModel.fromJson(response.data);
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException(
        message: 'Failed to update bookmark category. Please try again.',
      );
    }
  }

  @override
  Future<void> deleteBookmark(String id) async {
    try {
      await client.delete(
        ApiConstants.deleteBookmark(id),
      );
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException(
        message: 'Failed to delete bookmark. Please try again.',
      );
    }
  }

  @override
  Future<List<String>> getCategories() async {
    try {
      final response = await client.get(
        ApiConstants.categories,
      );

      if (response.data is! List) {
        throw const ServerException(
          message: 'Invalid response from server',
        );
      }

      return (response.data as List)
          .map((category) => category.toString())
          .toList();
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException(
        message: 'Failed to fetch categories. Please try again.',
      );
    }
  }
}
