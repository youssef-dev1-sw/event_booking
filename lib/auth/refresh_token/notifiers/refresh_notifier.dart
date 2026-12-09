import 'dart:async';

import 'package:event_booking/auth/models/login_respond.dart';
import 'package:event_booking/auth/refresh_token/models/refresh_model.dart';
import 'package:event_booking/auth/refresh_token/providers/refresh_provider.dart';
import 'package:event_booking/local/storage_token.dart';
import 'package:flutter_riverpod/experimental/persist.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class RefreshNotifier extends AsyncNotifier<LoginRespond?> {
  @override
  FutureOr<LoginRespond?> build() {
    return null;
  }

  Future<LoginRespond?> refreshItNow()async{
    state = AsyncLoading();
    try {
      final storage =  StorageToken();
      final refreshToken = await storage.getRefreshToken();
      final body = RefreshRequestModel(refresh_token: '$refreshToken');
      final serv=  ref.read(refreshServProvider);
      
      final respond = await serv.newRefreshToken(body: body);
      await storage.saveToken(respond.access_token, respond.refresh_token);

      state = AsyncData(respond);
      return respond;
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      rethrow;
    }
  }
  
}