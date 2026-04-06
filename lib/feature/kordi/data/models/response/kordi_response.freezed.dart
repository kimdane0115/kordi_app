// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kordi_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

KordiResponse<T> _$KordiResponseFromJson<T>(
    Map<String, dynamic> json, T Function(Object?) fromJsonT) {
  return _KordiResponse<T>.fromJson(json, fromJsonT);
}

/// @nodoc
mixin _$KordiResponse<T> {
  bool get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  String? get resultCode => throw _privateConstructorUsedError;
  T? get resultData => throw _privateConstructorUsedError;
  String? get errors => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $KordiResponseCopyWith<T, KordiResponse<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KordiResponseCopyWith<T, $Res> {
  factory $KordiResponseCopyWith(
          KordiResponse<T> value, $Res Function(KordiResponse<T>) then) =
      _$KordiResponseCopyWithImpl<T, $Res, KordiResponse<T>>;
  @useResult
  $Res call(
      {bool status,
      String? message,
      String? resultCode,
      T? resultData,
      String? errors});
}

/// @nodoc
class _$KordiResponseCopyWithImpl<T, $Res, $Val extends KordiResponse<T>>
    implements $KordiResponseCopyWith<T, $Res> {
  _$KordiResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = freezed,
    Object? resultCode = freezed,
    Object? resultData = freezed,
    Object? errors = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      resultCode: freezed == resultCode
          ? _value.resultCode
          : resultCode // ignore: cast_nullable_to_non_nullable
              as String?,
      resultData: freezed == resultData
          ? _value.resultData
          : resultData // ignore: cast_nullable_to_non_nullable
              as T?,
      errors: freezed == errors
          ? _value.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KordiResponseImplCopyWith<T, $Res>
    implements $KordiResponseCopyWith<T, $Res> {
  factory _$$KordiResponseImplCopyWith(_$KordiResponseImpl<T> value,
          $Res Function(_$KordiResponseImpl<T>) then) =
      __$$KordiResponseImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call(
      {bool status,
      String? message,
      String? resultCode,
      T? resultData,
      String? errors});
}

/// @nodoc
class __$$KordiResponseImplCopyWithImpl<T, $Res>
    extends _$KordiResponseCopyWithImpl<T, $Res, _$KordiResponseImpl<T>>
    implements _$$KordiResponseImplCopyWith<T, $Res> {
  __$$KordiResponseImplCopyWithImpl(_$KordiResponseImpl<T> _value,
      $Res Function(_$KordiResponseImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = freezed,
    Object? resultCode = freezed,
    Object? resultData = freezed,
    Object? errors = freezed,
  }) {
    return _then(_$KordiResponseImpl<T>(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      resultCode: freezed == resultCode
          ? _value.resultCode
          : resultCode // ignore: cast_nullable_to_non_nullable
              as String?,
      resultData: freezed == resultData
          ? _value.resultData
          : resultData // ignore: cast_nullable_to_non_nullable
              as T?,
      errors: freezed == errors
          ? _value.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)
class _$KordiResponseImpl<T> implements _KordiResponse<T> {
  const _$KordiResponseImpl(
      {required this.status,
      this.message,
      this.resultCode,
      this.resultData,
      this.errors});

  factory _$KordiResponseImpl.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$$KordiResponseImplFromJson(json, fromJsonT);

  @override
  final bool status;
  @override
  final String? message;
  @override
  final String? resultCode;
  @override
  final T? resultData;
  @override
  final String? errors;

  @override
  String toString() {
    return 'KordiResponse<$T>(status: $status, message: $message, resultCode: $resultCode, resultData: $resultData, errors: $errors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KordiResponseImpl<T> &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.resultCode, resultCode) ||
                other.resultCode == resultCode) &&
            const DeepCollectionEquality()
                .equals(other.resultData, resultData) &&
            (identical(other.errors, errors) || other.errors == errors));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, resultCode,
      const DeepCollectionEquality().hash(resultData), errors);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$KordiResponseImplCopyWith<T, _$KordiResponseImpl<T>> get copyWith =>
      __$$KordiResponseImplCopyWithImpl<T, _$KordiResponseImpl<T>>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$$KordiResponseImplToJson<T>(this, toJsonT);
  }
}

abstract class _KordiResponse<T> implements KordiResponse<T> {
  const factory _KordiResponse(
      {required final bool status,
      final String? message,
      final String? resultCode,
      final T? resultData,
      final String? errors}) = _$KordiResponseImpl<T>;

  factory _KordiResponse.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =
      _$KordiResponseImpl<T>.fromJson;

  @override
  bool get status;
  @override
  String? get message;
  @override
  String? get resultCode;
  @override
  T? get resultData;
  @override
  String? get errors;
  @override
  @JsonKey(ignore: true)
  _$$KordiResponseImplCopyWith<T, _$KordiResponseImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
