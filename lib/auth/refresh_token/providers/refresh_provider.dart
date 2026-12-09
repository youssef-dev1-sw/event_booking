import 'package:event_booking/auth/models/login_respond.dart';
import 'package:event_booking/auth/providers/auth_provider.dart';
import 'package:event_booking/auth/refresh_token/notifiers/refresh_notifier.dart';
import 'package:event_booking/auth/refresh_token/services/refresh_serv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final refreshServProvider = Provider<RefreshServ>((ref) {
  return RefreshServ(ref.read(dioProvider));
});

final refreshNotifierProvider =
    AsyncNotifierProvider<RefreshNotifier, LoginRespond?>(
      RefreshNotifier.new,
    );
