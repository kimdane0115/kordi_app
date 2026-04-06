// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kordi_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$KordiResponseImpl<T> _$$KordiResponseImplFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    _$KordiResponseImpl<T>(
      status: json['status'] as bool,
      message: json['message'] as String?,
      resultCode: json['resultCode'] as String?,
      resultData: _$nullableGenericFromJson(json['resultData'], fromJsonT),
      errors: json['errors'] as String?,
    );

Map<String, dynamic> _$$KordiResponseImplToJson<T>(
  _$KordiResponseImpl<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'resultCode': instance.resultCode,
      'resultData': _$nullableGenericToJson(instance.resultData, toJsonT),
      'errors': instance.errors,
    };

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) =>
    input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) =>
    input == null ? null : toJson(input);
