import 'package:fpdart/fpdart.dart';
import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/bookmark_entity.dart';
import '../../domain/entities/paginated_response_entity.dart';
import '../../domain/repositories/bookmark_repository.dart';
import '../datasources/bookmark_remote_data_source.dart';
import '../models/bookmark_model.dart';

class BookmarkRepositoryImpl implements BookmarkRepository {
  final BookmarkRemoteDataSource remoteDataSource;

  BookmarkRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, PaginatedResponseEntity<BookmarkEntity>>> getBookmarks({
    int page = 1,
    int size = 50,
    String? search,
    String? category,
  }) async {
    try {
      final response = await remoteDataSource.getBookmarks(
        page: page,
        size: size,
        search: search,
        category: category,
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
  Future<Either<Failure, BookmarkEntity>> getBookmarkById(String id) async {
    try {
      final bookmark = await remoteDataSource.getBookmarkById(id);
      return Right(bookmark);
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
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
  Future<Either<Failure, String>> syncBookmarks(
    List<BookmarkEntity> bookmarks,
  ) async {
    try {
      final bookmarkModels = bookmarks
          .map((entity) => BookmarkModel.fromEntity(entity))
          .toList();

      final message = await remoteDataSource.syncBookmarks(bookmarkModels);
      return Right(message);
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
  Future<Either<Failure, BookmarkEntity>> updateBookmarkCategory({
    required String bookmarkId,
    required String category,
    String? categoryId,
  }) async {
    try {
      final bookmark = await remoteDataSource.updateBookmarkCategory(
        bookmarkId: bookmarkId,
        category: category,
        categoryId: categoryId,
      );
      return Right(bookmark);
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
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
  Future<Either<Failure, void>> deleteBookmark(String id) async {
    try {
      await remoteDataSource.deleteBookmark(id);
      return const Right(null);
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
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
  Future<Either<Failure, List<String>>> getCategories() async {
    try {
      final categories = await remoteDataSource.getCategories();
      return Right(categories);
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
}
