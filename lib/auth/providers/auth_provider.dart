import 'package:dio/dio.dart';
import 'package:event_booking/Interceptors/auth_interceptor.dart';
import 'package:event_booking/admin/viwes/admin_dash_board.dart';
import 'package:event_booking/auth/models/login_respond.dart';
import 'package:event_booking/auth/notifier/login_notifier.dart';
import 'package:event_booking/auth/notifier/sign_up_notifier.dart';
import 'package:event_booking/auth/services/auth_serv.dart';
import 'package:event_booking/auth/views/loginbage.dart';
import 'package:event_booking/local/storage_token.dart';
import 'package:event_booking/profile/providers/profile_provider.dart';
import 'package:event_booking/user/views/event_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://rkiwcjkqypbfrwikmzqk.supabase.co',
      headers: {
        'apikey': 'sb_publishable_j7SulfbkxlsDzn7sYIqORg_FBDmasIZ',
        'Content-Type': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    AuthInterceptor(ref: ref, storage: StorageToken(), dio: dio),
  );

  return dio;
});

//all auth fun serv
final authServProvider = Provider<AuthServ>((ref) {
  return AuthServ(ref.read(dioProvider));
});
//all auth fun serv

//sign_up
final signUpNotifierProvider = AsyncNotifierProvider<SignUpNotifier, void>(
  SignUpNotifier.new,
);
//sign_up

//login
final loginNotifierProvider =
    AsyncNotifierProvider<LoginNotifier, LoginRespond?>(LoginNotifier.new);
//login

//check for role and login
final appStartProvider = FutureProvider<Widget>((ref) async {
  final isLogged = await StorageToken().isLogged();

  if (!isLogged) {
    return LoginPage();
  }

  final profile = await ref
      .read(getProfileNotifierProvider.notifier)
      .showProfileUser();

  if (profile.first.role == 'user') {
    return EventPage();
  } else if (profile.first.role == 'admin') {
    return AdminDashboard();
  } else {
    return LoginPage();
  }
});
//check for role and login
