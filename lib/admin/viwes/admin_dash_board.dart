
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AdminDashboard extends ConsumerStatefulWidget {
  const AdminDashboard({super.key});

  @override
  ConsumerState<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends ConsumerState<AdminDashboard> {
  static const Color primaryRed = Color(0xFFB51220);
  static const Color darkRed = Color(0xFF650A13);
  static const Color backgroundColor = Color(0xFFF7F7FA);

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 850;

    return Scaffold(
      backgroundColor: backgroundColor,
      drawer: isDesktop ? null : const Drawer(child: AdminSidebar()),
      body: Row(
        children: [
          if (isDesktop) const AdminSidebar(),
          Expanded(
            child: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? 32 : 18,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context, isDesktop),
                    const SizedBox(height: 20),

                    // Welcome panel
                    _buildWelcomeCard(),

                    const SizedBox(height: 22),

                    // Statistics cards
                    _buildStatistics(),

                    const SizedBox(height: 20),

                    // Add Event
                    _buildAddEvent(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Header
  Widget _buildHeader(BuildContext context, bool isDesktop) {
    return Row(
      children: [
        if (!isDesktop)
          Builder(
            builder: (context) => IconButton(
              onPressed: () => Scaffold.of(context).openDrawer(),
              icon: const Icon(Icons.menu, size: 27),
            ),
          ),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dashboard',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF191919),
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Manage your events and bookings',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none, size: 27),
        ),
        const SizedBox(width: 8),
        const CircleAvatar(
          backgroundColor: darkRed,
          child: Text(
            'A',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  // Smaller Welcome Card
  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 17,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF710B16),
            Color(0xFFB51220),
            Color(0xFFD52D40),
          ],
        ),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back, Admin 👋',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'Here is what is happening with your events today.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'ADMIN PANEL',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          const Icon(
            Icons.event_available,
            color: Colors.white30,
            size: 48,
          ),
        ],
      ),
    );
  }

  // Statistics
  Widget _buildStatistics() {
    final statistics = [
      _statCard(
        'Total Events',
        '24',
        Icons.calendar_month,
        Colors.red,
      ),
      _statCard(
        'Total Bookings',
        '128',
        Icons.confirmation_number_outlined,
        Colors.deepPurple,
      ),
      _statCard(
        'Total Users',
        '86',
        Icons.people_outline,
        Colors.blue,
      ),
      _statCard(
        'Total Revenue',
        '18,450 EGP',
        Icons.account_balance_wallet_outlined,
        Colors.green,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 1000;

        if (isWide) {
          return Row(
            children: [
              for (int i = 0; i < statistics.length; i++) ...[
                Expanded(child: SizedBox(height: 115, child: statistics[i])),
                if (i != statistics.length - 1)
                  const SizedBox(width: 14),
              ],
            ],
          );
        }

        // Keep all cards in one horizontal row on smaller screens.
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (int i = 0; i < statistics.length; i++) ...[
                SizedBox(
                  width: 195,
                  height: 115,
                  child: statistics[i],
                ),
                if (i != statistics.length - 1)
                  const SizedBox(width: 12),
              ],
            ],
          ),
        );
      },
    );
  }

  // Statistics Card
  Widget _statCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 43,
            width: 43,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 23),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 7),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Add Event Section
  Widget _buildAddEvent() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isSmall = constraints.maxWidth < 380;

          final description = const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Create Something New!',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Add a new event and let people discover it.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          );

          return isSmall
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Create Something New!',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Add a new event and let people discover it.',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 13),
                    _addEventButton(),
                  ],
                )
              : Row(
                  children: [
                    description,
                    const SizedBox(width: 10),
                    _addEventButton(),
                  ],
                );
        },
      ),
    );
  }

  Widget _addEventButton() {
    return ElevatedButton.icon(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Add Event clicked'),
          ),
        );
      },
      icon: const Icon(Icons.add, size: 19),
      label: const Text(
        'Add Event',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryRed,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 13,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(11),
        ),
      ),
    );
  }
}

// Admin Sidebar
class AdminSidebar extends StatelessWidget {
  const AdminSidebar({super.key});

  static const Color primaryRed = Color(0xFFB51220);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 235,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF710B16),
            Color(0xFF48070E),
          ],
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 35),
          const Icon(
            Icons.calendar_month,
            size: 55,
            color: Colors.white,
          ),
          const SizedBox(height: 12),
          const Text(
            'Event Booking',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'Admin',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 45),
          _menuItem(Icons.home, 'Dashboard', true),
          _menuItem(Icons.event, 'Events'),
          _menuItem(Icons.calendar_month, 'Bookings'),
          _menuItem(Icons.people_outline, 'Users'),
          _menuItem(Icons.layers_outlined, 'Categories'),
          _menuItem(Icons.bar_chart, 'Reports'),
          const Spacer(),
          _menuItem(Icons.logout, 'Logout'),
          const SizedBox(height: 25),
        ],
      ),
    );
  }

  Widget _menuItem(
    IconData icon,
    String title, [
    bool selected = false,
  ]) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: selected ? primaryRed : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.white, size: 24),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
          ),
        ),
        onTap: () {},
      ),
    );
  }
}
