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
            updateBookmarkCategoryUseCase:
                getIt<UpdateBookmarkCategoryUseCase>(),
            getCategoriesUseCase: getIt<GetCategoriesUseCase>(),
          ),
        ),
      ],
      child: MaterialApp.router(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF1DA1F2), // Twitter blue
            brightness: Brightness.light,
            primary: const Color(0xFF1DA1F2),
            secondary: const Color(0xFF14171A),
            surface: Colors.white,
            background: const Color(0xFFF5F8FA),
          ),
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFF5F8FA),
          appBarTheme: const AppBarTheme(
            elevation: 0,
            centerTitle: true,
            backgroundColor: Colors.white,
            foregroundColor: Color(0xFF14171A),
            titleTextStyle: TextStyle(
              color: Color(0xFF14171A),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          cardTheme: CardThemeData(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey.shade200, width: 1),
            ),
            color: Colors.white,
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF1DA1F2), width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              backgroundColor: const Color(0xFF1DA1F2),
              foregroundColor: Colors.white,
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF1DA1F2),
              textStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
