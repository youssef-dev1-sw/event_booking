
import 'dart:async';

import 'package:dio/dio.dart';
import 'package:event_booking/auth/models/login_request.dart';
import 'package:event_booking/auth/models/login_respond.dart';
import 'package:event_booking/auth/providers/auth_provider.dart';
import 'package:event_booking/handle/error_handle.dart';
import 'package:event_booking/local/storage_token.dart';
import 'package:event_booking/profile/models/profile_request.dart';
import 'package:event_booking/profile/providers/profile_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginNotifier extends AsyncNotifier<LoginRespond?> {
  @override
  FutureOr<LoginRespond?> build() {
    return null;
  }

  Future<void> loginUser(LoginRequest body) async {
    state = AsyncLoading();

    try {
      // 1. تجهيز الـ Services والـ Storage
      final storage = StorageToken();
      final serv = ref.read(authServProvider);
      final servOfProfile = ref.read(profileServProvider);

      // 2. تسجيل الدخول
      final respond = await serv.login(body: body);

      // 3. حفظ بيانات المستخدم والـ Tokens
      await storage.saveToken(
        respond.access_token,
        respond.refresh_token,
      );
      await storage.saveIdUser(respond.user.id);

      // 4. التأكد هل المستخدم عنده Profile بالفعل
      final profile = await servOfProfile.showProfile(
        userId: 'eq.${respond.user.id}',
      );

      // 5. إنشاء Profile لو مش موجود
      final fullName = await storage.getFullName();

      if (profile.isEmpty && fullName != null && fullName.trim().isNotEmpty) {
        final bodyOfProfile = ProfileRequest(
          id: respond.user.id,
          full_name: fullName,
        );

        await servOfProfile.createProfile(body: bodyOfProfile);

        // حذف الاسم المحفوظ بعد نجاح إنشاء الـ Profile
        await storage.removeFullName();
      }

      // 6. تحديث حالة الـ Notifier بنجاح
      state = AsyncData(respond);

    } on DioException catch (e, stackTrace) {
      // 7. معالجة أخطاء Dio
      final exception = ErrorHandle.handle(e);
      state = AsyncValue.error(exception, stackTrace);
      rethrow;

    } catch (e, stackTrace) {
      // 8. معالجة أي أخطاء أخرى
      state = AsyncValue.error(e, stackTrace);
      rethrow;
    }
  }
}
