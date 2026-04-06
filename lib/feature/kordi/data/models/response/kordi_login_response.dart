import 'package:freezed_annotation/freezed_annotation.dart';

part 'kordi_login_response.freezed.dart';
part 'kordi_login_response.g.dart';

@freezed
abstract class KordiLoginResponse with _$KordiLoginResponse {
  @JsonSerializable(explicitToJson: true)
  const factory KordiLoginResponse({
    required final String accessToken,
    required final String refreshToken,
  }) = _KordiLoginResponse;

  factory KordiLoginResponse.fromJson(Map<String, dynamic> json) =>
      _$KordiLoginResponseFromJson(json);
}
