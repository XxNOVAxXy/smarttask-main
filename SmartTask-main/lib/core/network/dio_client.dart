import 'package:dio/dio.dart';
import 'package:smart_task_manager/core/network/network_exceptions.dart';

class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://jsonplaceholder.typicode.com',
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 3),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(_createLoggingInterceptor());
  }

  InterceptorsWrapper _createLoggingInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        // print('🚀 PETICIÓN[${options.method}] => RUTA: ${options.path}');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        // print('✅ RESPUESTA[${response.statusCode}] => DATOS: ${response.data}');
        return handler.next(response);
      },
      onError: (DioException error, handler) {
        // print('❌ ERROR[${error.response?.statusCode}] => MENSAJE: ${error.message}');
        return handler.next(error);
      },
    );
  }

  // Petición GET
  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      final response = await _dio.get<dynamic>(
        path,
        queryParameters: queryParams,
      );
      return response;
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  // Petición POST
  Future<Response<dynamic>> post(
    String path, {
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await _dio.post<dynamic>(path, data: data);
      return response;
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  // Petición DELETE
  Future<Response<dynamic>> delete(String path) async {
    try {
      final response = await _dio.delete<dynamic>(path);
      return response;
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  // Petición PUT
  Future<Response<dynamic>> put(
    String path, {
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await _dio.put<dynamic>(path, data: data);
      return response;
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }
}
