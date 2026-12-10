class Result<T> {
  final T? value;
  final String? error;
  Result.success(T this.value) : error = null;
  Result.failure(String this.error) : value = null;
  bool get isSuccess => error == null;
}
