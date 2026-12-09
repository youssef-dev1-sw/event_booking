
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:event_booking/profile/providers/profile_provider.dart';

class EventPage extends ConsumerStatefulWidget {
  const EventPage({super.key});

  @override
  ConsumerState<EventPage> createState() {
    return _EventPageState();
  }
}

class _EventPageState extends ConsumerState<EventPage> {
  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(getProfileNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
        centerTitle: true,
      ),

      drawer: Drawer(
        child: profileState.when(
          loading: () {
            return const Center(
              child: CircularProgressIndicator(),
            );
          },
          error: (error, stackTrace) {
            return Center(
              child: Text(error.toString()),
            );
          },
          data: (profile) {
            if (profile.isEmpty) {
              return const Center(
                child: Text('Profile not found'),
              );
            }

            return ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: 4,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return UserAccountsDrawerHeader(
                    decoration: const BoxDecoration(
                      color: Colors.red,
                    ),
                    accountName: Text(
                      profile[0].full_name,
                    ),
                    accountEmail: Text(
                      profile[0].role,
                    ),
                    currentAccountPicture: CircleAvatar(
                      backgroundImage: AssetImage(
                        profile[0].role == 'admin'
                            ? 'images/admin.jpg'
                            : 'images/user.jpg',
                      ),
                    ),
                  );
                }

                final items = [
                  {
                    'title': 'Home',
                    'icon': Icons.home,
                  },
                  {
                    'title': 'My Bookings',
                    'icon': Icons.confirmation_number,
                  },
                  {
                    'title': 'Profile',
                    'icon': Icons.person,
                  },
                ];

                final item = items[index - 1];

                return ListTile(
                  leading: Icon(item['icon'] as IconData),
                  title: Text(item['title'] as String),
                  onTap: () {
                    Navigator.pop(context);
                  },
                );
              },
            );
          },
        ),
      ),

      body: const Center(
        child: Text('Events will appear here'),
      ),
    );
  }
}
