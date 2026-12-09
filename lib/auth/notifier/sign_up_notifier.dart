import 'dart:async';

import 'package:event_booking/auth/models/login_request.dart';
import 'package:event_booking/auth/providers/auth_provider.dart';
import 'package:event_booking/local/storage_token.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignUpNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {
    return null;
  }

  Future<void> signUpUser(LoginRequest body, String fullName) async {
    state = AsyncLoading();
    try {
      final storage = StorageToken();
      final serv = ref.read(authServProvider);
      await serv.signUp(body: body);
      await storage.saveFullName(fullName);

      state = AsyncData(null);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      rethrow;
    }
  }
}
