import 'package:dio/dio.dart';
import 'package:event_booking/auth/models/login_respond.dart';
import 'package:event_booking/auth/refresh_token/models/refresh_model.dart';

import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'refresh_serv.g.dart';

@RestApi(baseUrl: 'https://rkiwcjkqypbfrwikmzqk.supabase.co')
abstract class RefreshServ {
  factory RefreshServ(Dio dio) = _RefreshServ;

  @POST('/auth/v1/token?grant_type=refresh_token')
  Future<LoginRespond> newRefreshToken({
    @Body() required RefreshRequestModel body,
  });
}
