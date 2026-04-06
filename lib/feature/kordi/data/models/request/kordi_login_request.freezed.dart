// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kordi_login_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

KordiLoginRequest _$KordiLoginRequestFromJson(Map<String, dynamic> json) {
  return _KordiLoginRequest.fromJson(json);
}

/// @nodoc
mixin _$KordiLoginRequest {
  String get loginId => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $KordiLoginRequestCopyWith<KordiLoginRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KordiLoginRequestCopyWith<$Res> {
  factory $KordiLoginRequestCopyWith(
          KordiLoginRequest value, $Res Function(KordiLoginRequest) then) =
      _$KordiLoginRequestCopyWithImpl<$Res, KordiLoginRequest>;
  @useResult
  $Res call({String loginId, String password});
}

/// @nodoc
class _$KordiLoginRequestCopyWithImpl<$Res, $Val extends KordiLoginRequest>
    implements $KordiLoginRequestCopyWith<$Res> {
  _$KordiLoginRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loginId = null,
    Object? password = null,
  }) {
    return _then(_value.copyWith(
      loginId: null == loginId
          ? _value.loginId
          : loginId // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KordiLoginRequestImplCopyWith<$Res>
    implements $KordiLoginRequestCopyWith<$Res> {
  factory _$$KordiLoginRequestImplCopyWith(_$KordiLoginRequestImpl value,
          $Res Function(_$KordiLoginRequestImpl) then) =
      __$$KordiLoginRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String loginId, String password});
}

/// @nodoc
class __$$KordiLoginRequestImplCopyWithImpl<$Res>
    extends _$KordiLoginRequestCopyWithImpl<$Res, _$KordiLoginRequestImpl>
    implements _$$KordiLoginRequestImplCopyWith<$Res> {
  __$$KordiLoginRequestImplCopyWithImpl(_$KordiLoginRequestImpl _value,
      $Res Function(_$KordiLoginRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loginId = null,
    Object? password = null,
  }) {
    return _then(_$KordiLoginRequestImpl(
      loginId: null == loginId
          ? _value.loginId
          : loginId // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$KordiLoginRequestImpl implements _KordiLoginRequest {
  const _$KordiLoginRequestImpl(
      {required this.loginId, required this.password});

  factory _$KordiLoginRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$KordiLoginRequestImplFromJson(json);

  @override
  final String loginId;
  @override
  final String password;

  @override
  String toString() {
    return 'KordiLoginRequest(loginId: $loginId, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KordiLoginRequestImpl &&
            (identical(other.loginId, loginId) || other.loginId == loginId) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, loginId, password);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$KordiLoginRequestImplCopyWith<_$KordiLoginRequestImpl> get copyWith =>
      __$$KordiLoginRequestImplCopyWithImpl<_$KordiLoginRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KordiLoginRequestImplToJson(
      this,
    );
  }
}

abstract class _KordiLoginRequest implements KordiLoginRequest {
  const factory _KordiLoginRequest(
      {required final String loginId,
      required final String password}) = _$KordiLoginRequestImpl;

  factory _KordiLoginRequest.fromJson(Map<String, dynamic> json) =
      _$KordiLoginRequestImpl.fromJson;

  @override
  String get loginId;
  @override
  String get password;
  @override
  @JsonKey(ignore: true)
  _$$KordiLoginRequestImplCopyWith<_$KordiLoginRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
