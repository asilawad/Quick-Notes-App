import 'package:dio/dio.dart';

class DioExceptions implements Exception {
  late String message;

  DioExceptions.fromDioError(DioException dioError) {
    Map<DioExceptionType, String> errors = {
      DioExceptionType.cancel: "Request to API server was cancelled",
      DioExceptionType.connectionTimeout: "Connection timeout with API server",
      DioExceptionType.receiveTimeout:
          "Receive timeout in connection with API server",
      DioExceptionType.sendTimeout: "Send timeout in connection with API server",
      DioExceptionType.unknown: dioError.message?.contains("SocketException") == true
          ? "No Internet connection"
          : "Unexpected error occurred",
    };

    message = errors[dioError.type] ??
        _handleError(
          dioError.response?.statusCode,
          dioError.response?.data,
        );
  }

  @override
  String toString() => message;
}

String _handleError(int? statusCode, dynamic error) {
  Map<int, String> responseErrors = {
    301: '${error['message']}',
    400: '${error['message']}',
    401: '${error['message']}',
    403: '${error['message']}',
    404: '${error['message']}',
    500: '${error['message']}',
    502: '${error['message']}',
  };
  return responseErrors[statusCode] ?? error['message'] ?? 'Unknown error';
}
