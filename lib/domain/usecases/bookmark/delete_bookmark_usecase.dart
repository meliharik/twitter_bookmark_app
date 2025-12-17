import 'package:fpdart/fpdart.dart';
import '../../../core/error/failures.dart';
import '../../repositories/bookmark_repository.dart';
import '../usecase.dart';

class DeleteBookmarkUseCase implements UseCase<void, String> {
  final BookmarkRepository repository;

  DeleteBookmarkUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(String bookmarkId) async {
    return await repository.deleteBookmark(bookmarkId);
  }
}
