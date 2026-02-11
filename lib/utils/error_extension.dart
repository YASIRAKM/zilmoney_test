import 'package:dio/dio.dart';

abstract class Failure {
  final String message;
  Failure(this.message);
}

class ServerFailure extends Failure {
  ServerFailure(super.message);
}

class NetworkFailure extends Failure {
  NetworkFailure(super.message);
}

class UnknownFailure extends Failure {
  UnknownFailure(super.message);
}

extension ErrorExtension on DioException {
  Failure get failure {
    switch (type) {
      case DioExceptionType.connectionTimeout:
        return NetworkFailure("Connection timeout");
      case DioExceptionType.receiveTimeout:
        return NetworkFailure("Receive timeout");
      case DioExceptionType.sendTimeout:
        return NetworkFailure("Send timeout");
      case DioExceptionType.cancel:
        return NetworkFailure("Request cancelled");
      case DioExceptionType.badCertificate:
        return NetworkFailure("Bad certificate");
      case DioExceptionType.badResponse:
        return ServerFailure("Bad response");
      case DioExceptionType.connectionError:
        return NetworkFailure("Connection error");
      case DioExceptionType.unknown:
        return UnknownFailure("Unknown error");
    }
  }
}
