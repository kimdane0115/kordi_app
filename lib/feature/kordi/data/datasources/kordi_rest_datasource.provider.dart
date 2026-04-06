import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/feature/provider/kordi_datasource.provider.dart';
import '../../../../core/feature/repository/local_repository.dart';
import 'kordi_rest_datasource.dart';

final kordiRestDataSourceProvider = Provider<KordiRestDataSource>(
  (ref) {
    return callApi(ref, kordiBaseUrl, KordiRestDataSource.new);
  },
  dependencies: [localRepositoryProvider],
);
