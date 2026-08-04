import 'package:dio/dio.dart';
import 'package:fakestore/core/error/exceptions.dart';

class DioExceptionMapper {
  static Never map(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.connectionError:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        throw NetworkException('No internet connection.');

      case DioExceptionType.badResponse:
        switch (e.response?.statusCode) {
          case 400:
            throw ValidationException('Invalid request.');

          case 404:
            throw NotFoundException('Data not found.');

          case 500:
            throw ServerException('Server error.');

          default:
            throw UnknownException('Unexpected error.');
        }

      default:
        throw UnknownException('Unknown error.');
    }
  }
}