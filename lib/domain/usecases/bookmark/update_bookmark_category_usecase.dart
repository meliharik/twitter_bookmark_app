import 'package:fpdart/fpdart.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../entities/bookmark_entity.dart';
import '../../repositories/bookmark_repository.dart';
import '../usecase.dart';

class UpdateBookmarkCategoryUseCase
    implements UseCase<BookmarkEntity, UpdateBookmarkCategoryParams> {
  final BookmarkRepository repository;

  UpdateBookmarkCategoryUseCase(this.repository);

  @override
  Future<Either<Failure, BookmarkEntity>> call(
    UpdateBookmarkCategoryParams params,
  ) async {
    return await repository.updateBookmarkCategory(
      bookmarkId: params.bookmarkId,
      category: params.category,
      categoryId: params.categoryId,
    );
  }
}

class UpdateBookmarkCategoryParams extends Equatable {
  final String bookmarkId;
  final String category;
  final String? categoryId;

  const UpdateBookmarkCategoryParams({
    required this.bookmarkId,
    required this.category,
    this.categoryId,
  });

  @override
  List<Object?> get props => [bookmarkId, category, categoryId];
}
