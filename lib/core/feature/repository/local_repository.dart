import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/shared_preferences_provider.dart';

final localRepositoryProvider = ChangeNotifierProvider<LocalRepository>(
  (ref) {
    return LocalRepository(ref);
  },
  name: 'localRepositoryProvider',
  dependencies: [sharedPreferencesProvider],
);

class LocalRepository extends ChangeNotifier {
  final Ref ref;

  LocalRepository(this.ref);

  /// 토큰정보 불러오기
  String? getAccessToken() {
    var accessToken = ref.read(sharedPreferencesProvider).getString(SharedPreferencesKey.accessToken.name);
    debugPrint('accessToken : $accessToken');
    return accessToken;
  }

  /// 토큰정보 초기화
  Future<void> clearAccessToken() async {
    await ref.read(sharedPreferencesProvider).remove(SharedPreferencesKey.accessToken.name);
    notifyListeners();
  }

  /// 리프레시 토큰정보 불러오기
  String? getRefreshToken() {
    var refreshToken = ref.read(sharedPreferencesProvider).getString(SharedPreferencesKey.refreshToken.name);
    return refreshToken;
  }

  /// 토큰정보 저장
  Future<void> setToken({required String token, required String refreshToken}) async {
    await ref.read(sharedPreferencesProvider).setString(SharedPreferencesKey.accessToken.name, token);
    await ref.read(sharedPreferencesProvider).setString(SharedPreferencesKey.refreshToken.name, refreshToken);
    notifyListeners();
  }

  /// 리프레시 토큰정보 초기화
  Future<void> clearRefreshToken() async {
    await ref.read(sharedPreferencesProvider).remove(SharedPreferencesKey.refreshToken.name);
    notifyListeners();
  }

  Future<void> removeAll() async {
    await clearAccessToken();
    await clearRefreshToken();
  }
}
