import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/request/kordi_login_request.dart';
import '../models/response/kordi_login_response.dart';
import '../models/response/kordi_response.dart';

part 'kordi_rest_datasource.g.dart';

@RestApi()
abstract class KordiRestDataSource {
  factory KordiRestDataSource(Dio dio, {String baseUrl}) = _KordiRestDataSource;

  /// 로그인
  @POST('/users/login')
  Future<KordiResponse<KordiLoginResponse>> login(@Body() KordiLoginRequest request);

  /// 로그아웃
  @POST('/users/logout')
  Future<KordiResponse<dynamic>> logout();
}
