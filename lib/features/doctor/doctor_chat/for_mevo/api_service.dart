import 'dart:async';
import 'package:dio/dio.dart';
import 'extenssion.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  late Dio _dio;

  factory ApiService() => _instance;

  ApiService._internal() {
    _dio = Dio(BaseOptions(
      baseUrl: "https://emr-homolog.nexodata.com.br/",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Basic ZG91dG9yLWZhY2lsLWhtbDpFRUhMTkZKVHBHaHJZbWVQSlRHQllka2w='
      },
    ));

    // Add only response logging interceptor
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // Show API URL when hitting the API
        print('🌐 API CALL: ${options.method.toUpperCase()} ${options.uri}');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        // Show response data
        print('✅ RESPONSE: ${response.data}');
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        // Show error response
        print('❌ ERROR: ${e.response?.data}');
        return handler.next(e);
      },
    ));

  }

  // GET Request
  Future<dynamic> get(String url, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get(url, queryParameters: queryParameters);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // POST Request
  Future<dynamic> post(String url, {dynamic body, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.post(url, data: body, queryParameters: queryParameters);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // PUT Request
  Future<dynamic> put(String url, {dynamic body, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.put(url, data: body, queryParameters: queryParameters);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // DELETE Request
  Future<dynamic> delete(String url, {dynamic body, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.delete(url, data: body, queryParameters: queryParameters);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Response Handler
  dynamic _handleResponse(Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return response.data;
      case 400:
        throw BadRequestException("Bad request");
      case 401:
        throw UnauthorizedException("Unauthorized");
      case 404:
        throw NotFoundException("Not found");
      case 409:
        throw ConflictException("Conflict");
      case 500:
      default:
        throw FetchDataException("Server error: ${response.statusCode}");
    }
  }

  // Error Handler
  AppException _handleError(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return TimeoutException("Connection timeout");
    } else if (error.type == DioExceptionType.badResponse) {
      return FetchDataException("Server error: ${error.response?.statusCode}");
    } else if (error.type == DioExceptionType.unknown) {
      return FetchDataException("Network error");
    } else {
      return FetchDataException("Unexpected error");
    }
  }


  void updateToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }
}