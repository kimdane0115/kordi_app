import 'package:dio/dio.dart';

import '../../domain/repositories/kordi_repository.dart';
import '../datasources/kordi_rest_datasource.dart';
import '../models/request/kordi_login_request.dart';
import '../models/response/kordi_login_response.dart';
import '../models/response/kordi_response.dart';

class KordiRepositoryImpl extends KordiRepository {
  final KordiRestDataSource dataSource;
  KordiRepositoryImpl(this.dataSource);

  @override
  Future<KordiResponse<KordiLoginResponse>> login(KordiLoginRequest request) async {
    try {
      var result = await dataSource.login(request);
      return result;
    } catch (e) {
      if (e is DioException) {
        String? str = e.response?.data['message'];
        throw str ?? 'Unknown error';
      } else {
        rethrow;
      }
    }
  }

  @override
  Future<KordiResponse<dynamic>> logout() async {
    try {
      var result = await dataSource.logout();
      return result;
    } catch (e) {
      if (e is DioException) {
        String? str = e.response?.data['message'];
        throw str ?? 'Unknown error';
      } else {
        rethrow;
      }
    }
  }
}
