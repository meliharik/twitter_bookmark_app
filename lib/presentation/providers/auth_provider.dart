import 'package:flutter/foundation.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/auth_response_entity.dart';
import '../../domain/usecases/auth/is_authenticated_usecase.dart';
import '../../domain/usecases/auth/sign_in_usecase.dart';
import '../../domain/usecases/auth/sign_out_usecase.dart';
import '../../domain/usecases/auth/sign_up_usecase.dart';
import '../../domain/usecases/auth/verify_email_usecase.dart';

enum AuthState {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
  signUpSuccess,
  verifySuccess,
}

class AuthProvider extends ChangeNotifier {
  final SignUpUseCase signUpUseCase;
  final SignInUseCase signInUseCase;
  final VerifyEmailUseCase verifyEmailUseCase;
  final SignOutUseCase signOutUseCase;
  final IsAuthenticatedUseCase isAuthenticatedUseCase;

  AuthProvider({
    required this.signUpUseCase,
    required this.signInUseCase,
    required this.verifyEmailUseCase,
    required this.signOutUseCase,
    required this.isAuthenticatedUseCase,
  });

  AuthState _state = AuthState.initial;
  AuthState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String? _successMessage;
  String? get successMessage => _successMessage;

  AuthResponseEntity? _authResponse;
  AuthResponseEntity? get authResponse => _authResponse;

  void _setState(AuthState state) {
    _state = state;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    _setState(AuthState.error);
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> checkAuthentication() async {
    _setState(AuthState.loading);
    try {
      final isAuthenticated = await isAuthenticatedUseCase.call();
      if (isAuthenticated) {
        _setState(AuthState.authenticated);
      } else {
        _setState(AuthState.unauthenticated);
      }
    } catch (e) {
      _setState(AuthState.unauthenticated);
    }
  }

  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
    bool marketingEmails = false,
    bool productUpdates = false,
  }) async {
    _setState(AuthState.loading);
    _errorMessage = null;

    final result = await signUpUseCase.call(
      SignUpParams(
        email: email,
        password: password,
        fullName: fullName,
        marketingEmails: marketingEmails,
        productUpdates: productUpdates,
      ),
    );

    return result.fold(
      (failure) {
        _setError(_mapFailureToMessage(failure));
        return false;
      },
      (message) {
        _successMessage = message;
        _setState(AuthState.signUpSuccess);
        return true;
      },
    );
  }

  Future<bool> verifyEmail({
    required String token,
    String? password,
  }) async {
    _setState(AuthState.loading);
    _errorMessage = null;

    final result = await verifyEmailUseCase.call(
      VerifyEmailParams(
        token: token,
        password: password,
      ),
    );

    return result.fold(
      (failure) {
        _setError(_mapFailureToMessage(failure));
        return false;
      },
      (response) {
        _authResponse = response;
        if (password != null) {
          _setState(AuthState.authenticated);
        } else {
          _setState(AuthState.verifySuccess);
        }
        return true;
      },
    );
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _setState(AuthState.loading);
    _errorMessage = null;

    final result = await signInUseCase.call(
      SignInParams(
        email: email,
        password: password,
      ),
    );

    return result.fold(
      (failure) {
        _setError(_mapFailureToMessage(failure));
        return false;
      },
      (response) {
        _authResponse = response;
        _setState(AuthState.authenticated);
        return true;
      },
    );
  }

  Future<void> signOut() async {
    _setState(AuthState.loading);
    _errorMessage = null;

    final result = await signOutUseCase.call();

    result.fold(
      (failure) {
        _setError(_mapFailureToMessage(failure));
      },
      (_) {
        _authResponse = null;
        _setState(AuthState.unauthenticated);
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is NetworkFailure) {
      return failure.message;
    } else if (failure is UnauthorizedFailure) {
      return failure.message;
    } else if (failure is ValidationFailure) {
      return failure.message;
    } else {
      return 'An unexpected error occurred. Please try again.';
    }
  }
}
