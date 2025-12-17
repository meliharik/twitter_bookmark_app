import 'package:fpdart/fpdart.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../entities/bookmark_entity.dart';
import '../../entities/paginated_response_entity.dart';
import '../../repositories/bookmark_repository.dart';
import '../usecase.dart';

class GetBookmarksUseCase
    implements UseCase<PaginatedResponseEntity<BookmarkEntity>, GetBookmarksParams> {
  final BookmarkRepository repository;

  GetBookmarksUseCase(this.repository);

  @override
  Future<Either<Failure, PaginatedResponseEntity<BookmarkEntity>>> call(
    GetBookmarksParams params,
  ) async {
    return await repository.getBookmarks(
      page: params.page,
      size: params.size,
      search: params.search,
      category: params.category,
    );
  }
}

class GetBookmarksParams extends Equatable {
  final int page;
  final int size;
  final String? search;
  final String? category;

  const GetBookmarksParams({
    this.page = 1,
    this.size = 50,
    this.search,
    this.category,
  });

  @override
  List<Object?> get props => [page, size, search, category];
}
