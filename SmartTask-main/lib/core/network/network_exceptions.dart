import 'package:dio/dio.dart';

class NetworkException implements Exception {
  final String message;

  NetworkException(this.message);

  factory NetworkException.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(
          'Tiempo de conexión agotado. Revisa tu conexión a internet.',
        );

      case DioExceptionType.badResponse:
        return NetworkException._handleStatusCode(
          dioError.response?.statusCode,
        );

      case DioExceptionType.cancel:
        return NetworkException('La petición fue cancelada');

      case DioExceptionType.connectionError:
        return NetworkException(
          'Sin conexión a internet. Por favor, conéctate y vuelve a intentarlo.',
        );

      default:
        return NetworkException('Ocurrió un error inesperado');
    }
  }

  factory NetworkException._handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return NetworkException(
          'Petición inválida. Por favor, revisa tus datos.',
        );
      case 401:
        return NetworkException(
          'No autorizado. Por favor, inicia sesión de nuevo.',
        );
      case 404:
        return NetworkException('Recurso no encontrado.');
      case 500:
        return NetworkException(
          'Error del servidor. Por favor, inténtalo más tarde.',
        );
      default:
        return NetworkException('Error: HTTP $statusCode');
    }
  }

  @override
  String toString() => message;
}
