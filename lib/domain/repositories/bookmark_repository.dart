import 'package:fpdart/fpdart.dart';
import '../../core/error/failures.dart';
import '../entities/bookmark_entity.dart';
import '../entities/paginated_response_entity.dart';

/// Repository interface for bookmark operations
abstract class BookmarkRepository {
  /// Get paginated list of bookmarks
  Future<Either<Failure, PaginatedResponseEntity<BookmarkEntity>>> getBookmarks({
    int page = 1,
    int size = 50,
    String? search,
    String? category,
  });

  /// Get bookmark details by ID
  Future<Either<Failure, BookmarkEntity>> getBookmarkById(String id);

  /// Sync bookmarks from mobile
  Future<Either<Failure, String>> syncBookmarks(List<BookmarkEntity> bookmarks);

  /// Update bookmark category
  Future<Either<Failure, BookmarkEntity>> updateBookmarkCategory({
    required String bookmarkId,
    required String category,
    String? categoryId,
  });

  /// Delete a bookmark
  Future<Either<Failure, void>> deleteBookmark(String id);

  /// Get all categories
  Future<Either<Failure, List<String>>> getCategories();
}
