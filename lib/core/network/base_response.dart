import 'package:freezed_annotation/freezed_annotation.dart';

part 'base_response.freezed.dart';
part 'base_response.g.dart';

/// Interface to allow ErrorHandler to probe for success without generation dependency.
abstract interface class IBaseResponse {
  bool get success;
  String get message;
}

@Freezed(genericArgumentFactories: true)
sealed class BaseResponse<T> with _$BaseResponse<T> implements IBaseResponse {
  const factory BaseResponse({
    required bool success,
    required String message,
    T? data,
  }) = _BaseResponse<T>;

  factory BaseResponse.fromJson(Map<String, dynamic> json, T Function(Object?) fromJsonT) => 
      _$BaseResponseFromJson(json, fromJsonT);
}
