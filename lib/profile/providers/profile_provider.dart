import 'package:event_booking/auth/providers/auth_provider.dart';
import 'package:event_booking/profile/models/profile_user.dart';
import 'package:event_booking/profile/notifiers/get_profile_notifier.dart';
import 'package:event_booking/profile/services/profile_serv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileServProvider = Provider<ProfileServ>((ref) {
  return ProfileServ(ref.read(dioProvider));
});

final getProfileNotifierProvider =
    AsyncNotifierProvider<GetProfileNotifier, List<ProfileUser>>(
  GetProfileNotifier.new,
);
