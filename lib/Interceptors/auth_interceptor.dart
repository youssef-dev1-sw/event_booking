
import 'package:dio/dio.dart';
import 'package:event_booking/auth/refresh_token/providers/refresh_provider.dart';
import 'package:event_booking/local/storage_token.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthInterceptor extends Interceptor {
  final Ref ref;
  final StorageToken storage;
  final Dio dio;

  static const String apiKey =
      'sb_publishable_j7SulfbkxlsDzn7sYIqORg_FBDmasIZ';

  AuthInterceptor({
    required this.ref,
    required this.storage,
    required this.dio,
  });

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      options.headers['apikey'] = apiKey;
      options.headers['Content-Type'] = 'application/json';

      final oldAccessToken = await storage.getAccecToken();

      print(
        'TOKEN EXISTS: ${oldAccessToken != null && oldAccessToken.isNotEmpty}',
      );
      print('REQUEST URL: ${options.uri}');

      final isAuthRequest =
          options.path.contains('/auth/v1/signup') ||
          options.path.contains('/auth/v1/token');

      if (!isAuthRequest &&
          oldAccessToken != null &&
          oldAccessToken.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $oldAccessToken';
      }

      handler.next(options);
    } catch (e) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: e,
        ),
      );
    }
  }

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    print('RESPONSE STATUS: ${response.statusCode}');
    print('RESPONSE URL: ${response.requestOptions.uri}');
    print('RESPONSE DATA: ${response.data}');

    handler.next(response);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    print('STATUS: ${err.response?.statusCode}');
    print('SERVER MESSAGE: ${err.response?.data}');

    final options = err.requestOptions;

    if (err.response?.statusCode != 401) {
      handler.next(err);
      return;
    }

    if (options.extra['retried'] == true) {
      handler.next(err);
      return;
    }

    final isAuthRequest =
        options.path.contains('/auth/v1/signup') ||
        options.path.contains('/auth/v1/token');

    if (isAuthRequest) {
      handler.next(err);
      return;
    }

    try {
      final newTokens = await ref
          .read(refreshNotifierProvider.notifier)
          .refreshItNow();

      if (newTokens == null) {
        handler.next(err);
        return;
      }

      options.extra['retried'] = true;

      options.headers['Authorization'] =
          'Bearer ${newTokens.access_token}';

      final response = await dio.fetch(options);

      handler.resolve(response);
    } catch (e) {
      print('REFRESH FAILED: $e');
      handler.next(err);
    }
  }
}
