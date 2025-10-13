//xác định yêu cầu gửi đến server có được trả về thành công hay không

import 'package:dio/dio.dart';

sealed class DataState<T> {
  final T? data;
  final DioException? error;

  const DataState({this.data, this.error});

  bool get isSuccess => this is DataSuccess<T>;
  bool get isFailure => this is DataFailed<T>;
}

final class DataSuccess<T> extends DataState<T> {
  const DataSuccess(T data) : super(data: data);
}

final class DataFailed<T> extends DataState<T> {
  const DataFailed(DioException error) : super(error: error);
}