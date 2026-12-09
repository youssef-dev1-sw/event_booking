import 'package:event_booking/profile/models/profile_user.dart';
import 'package:event_booking/profile/providers/profile_provider.dart';
import 'package:event_booking/user/views/event_page.dart';
import 'package:event_booking/auth/providers/auth_provider.dart';
import 'package:event_booking/auth/views/loginbage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://rkiwcjkqypbfrwikmzqk.supabase.co",
    publishableKey: "sb_publishable_j7SulfbkxlsDzn7sYIqORg_FBDmasIZ",
  );

  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() {
    return _MyAppState();
  }
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  Widget build(BuildContext context) {
    final appStart = ref.watch(appStartProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: appStart.when(
        data: (page) {
          return page;
        },
        error: (error, stackTrace) {
          return Text(error.toString());
        },
        loading: () {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        },
      ),
    );
  }
}
