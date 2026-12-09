import 'dart:async';

import 'package:event_booking/local/storage_token.dart';
import 'package:event_booking/profile/models/profile_user.dart';
import 'package:event_booking/profile/providers/profile_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GetProfileNotifier extends AsyncNotifier<List<ProfileUser>> {
  @override
  FutureOr<List<ProfileUser>> build() async {
    return await showProfileUser();
  }

  Future<List<ProfileUser>> showProfileUser() async {
    state = AsyncLoading();
    try {
      final storage = StorageToken();
      final userId = await storage.getIdUser();
      final serv = ref.read(profileServProvider);
      final respond = await serv.showProfile(userId: "eq.$userId");
      state = AsyncData(respond);
      return respond;
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      rethrow;
    }
  }
}
