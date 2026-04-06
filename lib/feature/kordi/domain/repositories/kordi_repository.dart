import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/datasources/kordi_rest_datasource.provider.dart';
import '../../data/models/request/kordi_login_request.dart';
import '../../data/models/response/kordi_login_response.dart';
import '../../data/models/response/kordi_response.dart';
import '../../data/repositories/kordi_repository_impl.dart';

part 'kordi_repository.g.dart';

// final kordiRepositoryProvider = Provider<KordiRepository>(
//   (ref) {
//     return KordiRepositoryImpl(ref.watch(kordiRestDataSourceProvider));
//   },
// );
@Riverpod(keepAlive: true)
KordiRepository kordiRepository(Ref ref) {
  return KordiRepositoryImpl(ref.watch(kordiRestDataSourceProvider));
}

abstract class KordiRepository {
  Future<KordiResponse<KordiLoginResponse>> login(KordiLoginRequest request);
  Future<KordiResponse<dynamic>> logout();
}
