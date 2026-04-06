import 'package:freezed_annotation/freezed_annotation.dart';

part 'kordi_login_request.freezed.dart';
part 'kordi_login_request.g.dart';

@freezed
abstract class KordiLoginRequest with _$KordiLoginRequest {
  @JsonSerializable(explicitToJson: true)
  const factory KordiLoginRequest({
    required final String loginId,
    required final String password,
  }) = _KordiLoginRequest;

  factory KordiLoginRequest.fromJson(Map<String, dynamic> json) =>
      _$KordiLoginRequestFromJson(json);
}
