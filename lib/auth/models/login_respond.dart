import 'package:event_booking/auth/models/user_model.dart';

class LoginRespond {
  final String access_token;
  final String refresh_token;
  final UserModel user;

  LoginRespond({
    required this.access_token,
    required this.refresh_token,
    required this.user,
  });

  factory LoginRespond.fromJson(Map<String, dynamic> json) {
    return LoginRespond(
      access_token: json['access_token'],
      refresh_token: json['refresh_token'],
      user: UserModel.fromJson(json['user']),
    );
  }
}
