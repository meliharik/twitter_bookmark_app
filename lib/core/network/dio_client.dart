import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../constants/api_constants.dart';
import '../error/exceptions.dart';
import '../storage/token_storage.dart';

/// Configured Dio client for making HTTP requests
class DioClient {
  final Dio _dio;
  final TokenStorage _tokenStorage;

  DioClient({
    required TokenStorage tokenStorage,
    Dio? dio,
  })  : _tokenStorage = tokenStorage,
        _dio = dio ?? Dio() {
    _configureDio();
  }

  void _configureDio() {
    _dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: ApiConstants.connectTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
      headers: {
        ApiConstants.contentType: ApiConstants.applicationJson,
      },
    );

    // Add logging interceptor in debug mode
    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          error: true,
          requestHeader: true,
          responseHeader: false,
          request: true,
          logPrint: (obj) => debugPrint('🌐 API: $obj'),
        ),
      );
    }

    // Add interceptors
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: _onRequest,
        onError: _onError,
      ),
    );
  }

  Future<void> _onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Add authorization token if available
    final token = await _tokenStorage.getToken();
    if (token != null) {
      options.headers[ApiConstants.authorization] = 'Bearer $token';
    }

    handler.next(options);
  }

  void _onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) {
    // Log error in debug mode
    if (kDebugMode) {
      debugPrint('❌ API Error: ${error.type}');
      debugPrint('   URL: ${error.requestOptions.uri}');
      debugPrint('   Message: ${error.message}');
    }

    final exception = _handleDioError(error);
    handler.reject(
      DioException(
        requestOptions: error.requestOptions,
        error: exception,
        response: error.response,
        type: error.type,
      ),
    );
  }

  AppException _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException(
          message: 'Connection timeout. Please try again.',
        );

      case DioExceptionType.connectionError:
        return const NetworkException(
          message: 'No internet connection. Please check your network.',
        );

      case DioExceptionType.badResponse:
        return _handleResponseError(error.response);

      case DioExceptionType.cancel:
        return const AppException(
          message: 'Request cancelled.',
        );

      default:
        return const NetworkException();
    }
  }

  AppException _handleResponseError(Response? response) {
    if (response == null) {
      return const ServerException(message: 'Unknown server error');
    }

    final statusCode = response.statusCode ?? 0;
    final message = _extractErrorMessage(response.data);

    switch (statusCode) {
      case 400:
        return ServerException(
          message: message ?? 'Bad request',
          statusCode: statusCode,
        );

      case 401:
        return UnauthorizedException(
          message: message ?? 'Session expired. Please login again.',
          statusCode: statusCode,
        );

      case 403:
        return ForbiddenException(
          message: message ?? 'You do not have permission to access this resource.',
          statusCode: statusCode,
        );

      case 404:
        return NotFoundException(
          message: message ?? 'Resource not found',
          statusCode: statusCode,
        );

      case 500:
      case 502:
      case 503:
        return ServerException(
          message: message ?? 'Server error. Please try again later.',
          statusCode: statusCode,
        );

      case 504:
        return ServerException(
          message: message ?? 'Server is taking too long to respond. Please try again later.',
          statusCode: statusCode,
        );

      default:
        return ServerException(
          message: message ?? 'Unknown error occurred',
          statusCode: statusCode,
        );
    }
  }

  String? _extractErrorMessage(dynamic data) {
    if (data == null) return null;

    if (data is Map<String, dynamic>) {
      // Try common error message keys
      return data['message'] as String? ??
          data['error'] as String? ??
          data['errorMessage'] as String?;
    }

    if (data is String) {
      return data;
    }

    return null;
  }

  // HTTP Methods

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw e.error ?? e;
    }
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw e.error ?? e;
    }
  }

  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw e.error ?? e;
    }
  }

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw e.error ?? e;
    }
  }

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw e.error ?? e;
    }
  }
}
