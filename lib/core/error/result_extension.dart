import 'package:result_dart/result_dart.dart';

/// Extension method to unwrap AsyncResult into a Future value or throw the failure.
extension ResultExtension<T extends Object> on Result<T> {
  /// Unwraps the Result into the contained value or throws the failure.
  ///
  /// Use it to simplify getting the value from a Result,
  /// letting errors propagate as exceptions.
  Future<T> unwrap() async {
    return fold((data) => data, (failure) => throw failure);
  }
}
