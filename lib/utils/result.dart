import 'package:pocketbase/pocketbase.dart';
import './error.dart' show Error;

/// Generic wrapper for service responses
class Result<T> {
  final bool isSuccess;
  final Error error;
  final T? _value;

  const Result._(this._value, this.isSuccess, this.error);

  bool get isFailure => !isSuccess;

  T get value {
    if (isFailure) {
      throw StateError("The value of a failure result can't be accessed.");
    }
    return _value as T;
  }

  factory Result.success(T value) {
    return Result._(value, true, Error.none);
  }

  factory Result.failure(Error error) {
    return Result._(null, false, error);
  }

  factory Result.validationFailure(Error error) {
    return Result._(null, false, error);
  }
}

extension FutureResult<T> on Future<T> {
  Future<Result<T>> asResult() async {
    try {
      final value = await this;
      return Result.success(value);
    } on ClientException catch (e) {
      return Result.failure(
        Error(e.statusCode.toString(), e.response.toString()),
      );
    } catch (e) {
      return Result.failure(
        Error("UNKNOWN", e.toString()),
      );
    }
  }
}
