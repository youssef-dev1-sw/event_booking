import 'package:dio/dio.dart';
import 'package:event_booking/auth/models/login_request.dart';
import 'package:event_booking/auth/models/login_respond.dart';
import 'package:event_booking/auth/models/signup_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'auth_serv.g.dart';

@RestApi(baseUrl: 'https://rkiwcjkqypbfrwikmzqk.supabase.co')
abstract class AuthServ {
  factory AuthServ(Dio dio) = _AuthServ;

  @POST('/auth/v1/signup')
  Future<void> signUp({@Body() required LoginRequest body});

  @POST("/auth/v1/token?grant_type=password")
  Future<LoginRespond> login({@Body() required LoginRequest body});

  @POST('/auth/v1/logout')
  Future<void> logout();

}
