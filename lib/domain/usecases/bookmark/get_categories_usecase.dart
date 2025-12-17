import 'package:fpdart/fpdart.dart';
import '../../../core/error/failures.dart';
import '../../repositories/bookmark_repository.dart';
import '../usecase.dart';

class GetCategoriesUseCase implements NoParamsUseCase<List<String>> {
  final BookmarkRepository repository;

  GetCategoriesUseCase(this.repository);

  @override
  Future<Either<Failure, List<String>>> call() async {
    return await repository.getCategories();
  }
}
