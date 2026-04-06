// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kordi_login_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

KordiLoginResponse _$KordiLoginResponseFromJson(Map<String, dynamic> json) {
  return _KordiLoginResponse.fromJson(json);
}

/// @nodoc
mixin _$KordiLoginResponse {
  String get accessToken => throw _privateConstructorUsedError;
  String get refreshToken => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $KordiLoginResponseCopyWith<KordiLoginResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KordiLoginResponseCopyWith<$Res> {
  factory $KordiLoginResponseCopyWith(
          KordiLoginResponse value, $Res Function(KordiLoginResponse) then) =
      _$KordiLoginResponseCopyWithImpl<$Res, KordiLoginResponse>;
  @useResult
  $Res call({String accessToken, String refreshToken});
}

/// @nodoc
class _$KordiLoginResponseCopyWithImpl<$Res, $Val extends KordiLoginResponse>
    implements $KordiLoginResponseCopyWith<$Res> {
  _$KordiLoginResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? refreshToken = null,
  }) {
    return _then(_value.copyWith(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KordiLoginResponseImplCopyWith<$Res>
    implements $KordiLoginResponseCopyWith<$Res> {
  factory _$$KordiLoginResponseImplCopyWith(_$KordiLoginResponseImpl value,
          $Res Function(_$KordiLoginResponseImpl) then) =
      __$$KordiLoginResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String accessToken, String refreshToken});
}

/// @nodoc
class __$$KordiLoginResponseImplCopyWithImpl<$Res>
    extends _$KordiLoginResponseCopyWithImpl<$Res, _$KordiLoginResponseImpl>
    implements _$$KordiLoginResponseImplCopyWith<$Res> {
  __$$KordiLoginResponseImplCopyWithImpl(_$KordiLoginResponseImpl _value,
      $Res Function(_$KordiLoginResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? refreshToken = null,
  }) {
    return _then(_$KordiLoginResponseImpl(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$KordiLoginResponseImpl implements _KordiLoginResponse {
  const _$KordiLoginResponseImpl(
      {required this.accessToken, required this.refreshToken});

  factory _$KordiLoginResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$KordiLoginResponseImplFromJson(json);

  @override
  final String accessToken;
  @override
  final String refreshToken;

  @override
  String toString() {
    return 'KordiLoginResponse(accessToken: $accessToken, refreshToken: $refreshToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KordiLoginResponseImpl &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, accessToken, refreshToken);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$KordiLoginResponseImplCopyWith<_$KordiLoginResponseImpl> get copyWith =>
      __$$KordiLoginResponseImplCopyWithImpl<_$KordiLoginResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KordiLoginResponseImplToJson(
      this,
    );
  }
}

abstract class _KordiLoginResponse implements KordiLoginResponse {
  const factory _KordiLoginResponse(
      {required final String accessToken,
      required final String refreshToken}) = _$KordiLoginResponseImpl;

  factory _KordiLoginResponse.fromJson(Map<String, dynamic> json) =
      _$KordiLoginResponseImpl.fromJson;

  @override
  String get accessToken;
  @override
  String get refreshToken;
  @override
  @JsonKey(ignore: true)
  _$$KordiLoginResponseImplCopyWith<_$KordiLoginResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
