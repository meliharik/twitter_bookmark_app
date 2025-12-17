import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import '../../data/datasources/auth_remote_data_source.dart';
import '../../data/datasources/bookmark_remote_data_source.dart';
import '../../data/datasources/user_remote_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/bookmark_repository_impl.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/bookmark_repository.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/usecases/auth/is_authenticated_usecase.dart';
import '../../domain/usecases/auth/sign_in_usecase.dart';
import '../../domain/usecases/auth/sign_out_usecase.dart';
import '../../domain/usecases/auth/sign_up_usecase.dart';
import '../../domain/usecases/auth/verify_email_usecase.dart';
import '../../domain/usecases/bookmark/delete_bookmark_usecase.dart';
import '../../domain/usecases/bookmark/get_bookmarks_usecase.dart';
import '../../domain/usecases/bookmark/get_categories_usecase.dart';
import '../../domain/usecases/bookmark/update_bookmark_category_usecase.dart';
import '../../domain/usecases/user/get_current_user_usecase.dart';
import '../network/dio_client.dart';
import '../storage/token_storage.dart';

final getIt = GetIt.instance;

/// Initialize dependency injection
Future<void> initializeDependencies() async {
  // Core
  // External dependencies
  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );

  getIt.registerLazySingleton<Dio>(() => Dio());

  // Storage
  getIt.registerLazySingleton<TokenStorage>(
    () => TokenStorage(secureStorage: getIt()),
  );

  // Network
  getIt.registerLazySingleton<DioClient>(
    () => DioClient(
      tokenStorage: getIt(),
      dio: getIt(),
    ),
  );

  // Data Sources
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: getIt()),
  );

  getIt.registerLazySingleton<BookmarkRemoteDataSource>(
    () => BookmarkRemoteDataSourceImpl(client: getIt()),
  );

  getIt.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(client: getIt()),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: getIt(),
      tokenStorage: getIt(),
    ),
  );

  getIt.registerLazySingleton<BookmarkRepository>(
    () => BookmarkRepositoryImpl(
      remoteDataSource: getIt(),
    ),
  );

  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(
      remoteDataSource: getIt(),
    ),
  );

  // Use Cases - Auth
  getIt.registerLazySingleton(() => SignUpUseCase(getIt()));
  getIt.registerLazySingleton(() => SignInUseCase(getIt()));
  getIt.registerLazySingleton(() => VerifyEmailUseCase(getIt()));
  getIt.registerLazySingleton(() => SignOutUseCase(getIt()));
  getIt.registerLazySingleton(() => IsAuthenticatedUseCase(getIt()));

  // Use Cases - Bookmark
  getIt.registerLazySingleton(() => GetBookmarksUseCase(getIt()));
  getIt.registerLazySingleton(() => DeleteBookmarkUseCase(getIt()));
  getIt.registerLazySingleton(() => UpdateBookmarkCategoryUseCase(getIt()));
  getIt.registerLazySingleton(() => GetCategoriesUseCase(getIt()));

  // Use Cases - User
  getIt.registerLazySingleton(() => GetCurrentUserUseCase(getIt()));
}
