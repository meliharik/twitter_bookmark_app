import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_constants.dart';
import 'core/di/injection_container.dart';
import 'core/router/app_router.dart';
import 'domain/usecases/auth/is_authenticated_usecase.dart';
import 'domain/usecases/auth/sign_in_usecase.dart';
import 'domain/usecases/auth/sign_out_usecase.dart';
import 'domain/usecases/auth/sign_up_usecase.dart';
import 'domain/usecases/auth/verify_email_usecase.dart';
import 'domain/usecases/bookmark/delete_bookmark_usecase.dart';
import 'domain/usecases/bookmark/get_bookmarks_usecase.dart';
import 'domain/usecases/bookmark/get_categories_usecase.dart';
import 'domain/usecases/bookmark/update_bookmark_category_usecase.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/bookmark_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            signUpUseCase: getIt<SignUpUseCase>(),
            signInUseCase: getIt<SignInUseCase>(),
            verifyEmailUseCase: getIt<VerifyEmailUseCase>(),
            signOutUseCase: getIt<SignOutUseCase>(),
            isAuthenticatedUseCase: getIt<IsAuthenticatedUseCase>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => BookmarkProvider(
            getBookmarksUseCase: getIt<GetBookmarksUseCase>(),
            deleteBookmarkUseCase: getIt<DeleteBookmarkUseCase>(),
            updateBookmarkCategoryUseCase: getIt<UpdateBookmarkCategoryUseCase>(),
            getCategoriesUseCase: getIt<GetCategoriesUseCase>(),
          ),
        ),
      ],
      child: MaterialApp.router(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
          ),
          useMaterial3: true,
        ),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
