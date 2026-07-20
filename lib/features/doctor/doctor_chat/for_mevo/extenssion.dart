class AppException implements Exception {
  final String message;
  final int? code;
  final String? prefix;

  AppException(this.message, {this.code, this.prefix});

  @override
  String toString() {
    return prefix != null ? '$prefix: $message' : message;
  }
}

class FetchDataException extends AppException {
  FetchDataException([String message = ''])
      : super(message, code: 000, prefix: 'Error During Communication');
}

class BadRequestException extends AppException {
  BadRequestException([String message = ''])
      : super(message, code: 400, prefix: 'Invalid Request');
}

class UnauthorizedException extends AppException {
  UnauthorizedException([String message = ''])
      : super(message, code: 401, prefix: 'Unauthorized');
}

class NotFoundException extends AppException {
  NotFoundException([String message = ''])
      : super(message, code: 404, prefix: 'Not Found');
}

class ConflictException extends AppException {
  ConflictException([String message = ''])
      : super(message, code: 409, prefix: 'Conflict');
}

class TimeoutException extends AppException {
  TimeoutException([String message = ''])
      : super(message, code: 408, prefix: 'Request Timeout');
}

class InternalServerException extends AppException {
  InternalServerException([String message = ''])
      : super(message, code: 500, prefix: 'Internal Server Error');
}