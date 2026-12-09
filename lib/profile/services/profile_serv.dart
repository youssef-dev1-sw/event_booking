import 'package:dio/dio.dart';
import 'package:event_booking/profile/models/profile_request.dart';
import 'package:event_booking/profile/models/profile_user.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'profile_serv.g.dart';

@RestApi(baseUrl: 'https://rkiwcjkqypbfrwikmzqk.supabase.co')
abstract class ProfileServ {
  factory ProfileServ(Dio dio) = _ProfileServ;

  @POST('/rest/v1/profile')
  Future<void> createProfile({@Body() required ProfileRequest body});

  @GET('/rest/v1/profile')
  Future<List<ProfileUser>> showProfile({@Query('id') required String userId});
}
