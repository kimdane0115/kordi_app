import 'package:freezed_annotation/freezed_annotation.dart';

part 'kordi_response.freezed.dart';
part 'kordi_response.g.dart';

@Freezed(genericArgumentFactories: true)
abstract class KordiResponse<T> with _$KordiResponse<T> {
  const factory KordiResponse({
    required final bool status,
    final String? message,
    final String? resultCode,
    final T? resultData,
    final String? errors,
  }) = _KordiResponse<T>;

  factory KordiResponse.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$KordiResponseFromJson(json, fromJsonT);
}
