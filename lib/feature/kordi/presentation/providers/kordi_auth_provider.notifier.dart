import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/feature/repository/local_repository.dart';
import '../../data/models/request/kordi_login_request.dart';
import '../../domain/repositories/kordi_repository.dart';

class KordiAuthState {
  final String? accessToken;
  final String? refreshToken;
  final bool isLoggedIn;

  const KordiAuthState({
    this.accessToken,
    this.refreshToken,
    this.isLoggedIn = false,
  });

  KordiAuthState copyWith({
    String? accessToken,
    String? refreshToken,
    bool? isLoggedIn,
  }) {
    return KordiAuthState(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
    );
  }
}

final kordiAuthProvider = StateNotifierProvider<KordiAuthNotifier, KordiAuthState>(
  (ref) => KordiAuthNotifier(ref),
);

class KordiAuthNotifier extends StateNotifier<KordiAuthState> {
  final Ref ref;

  KordiAuthNotifier(this.ref) : super(const KordiAuthState());

  Future<void> login(String loginId, String password) async {
    final request = KordiLoginRequest(loginId: loginId, password: password);
    final result = await ref.read(kordiRepositoryProvider).login(request);

    if (result.status && result.resultData != null) {
      // 토큰 저장
      await ref.read(localRepositoryProvider).setToken(
            token: result.resultData!.accessToken,
            refreshToken: result.resultData!.refreshToken,
          );

      state = KordiAuthState(
        accessToken: result.resultData!.accessToken,
        refreshToken: result.resultData!.refreshToken,
        isLoggedIn: true,
      );
    } else {
      throw result.message ?? '로그인 실패';
    }
  }

  Future<void> logout() async {
    try {
      await ref.read(kordiRepositoryProvider).logout();
    } finally {
      // 토큰 삭제
      await ref.read(localRepositoryProvider).removeAll();
      state = const KordiAuthState();
    }
  }
}
