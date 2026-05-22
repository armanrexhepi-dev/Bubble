import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../core/mobile_layout.dart';
import '../../theme/app_theme.dart';
import '../assistant/assistant_screen.dart';
import '../bubble/create_bubble_screen.dart';
import '../chat/chat_inbox_screen.dart';
import '../home/home_screen.dart';
import '../map/map_screen.dart';
import '../notifications/notifications_screen.dart';
import '../profile/profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    appState.addListener(_refresh);
  }

  @override
  void dispose() {
    appState.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    const pages = [
      HomeScreen(),
      MapScreen(),
      AssistantScreen(),
      ChatInboxScreen(),
      ProfileScreen(),
    ];

    final unreadNotif = appState.unreadNotifications;
    final unreadChat = appState.unreadChats;
    final hideLabels = MediaQuery.sizeOf(context).width < 380;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: MobileLayout.padH,
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                  gradient: AppTheme.brandGradient,
                  borderRadius: BorderRadius.circular(9)),
              child: const Icon(Icons.bubble_chart_rounded,
                  color: Colors.white, size: 18),
            ),
            const SizedBox(width: 8),
            Text(_titleFor(_index)),
          ],
        ),
        actions: [
          IconButton(
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_rounded,
                    color: AppTheme.notify, size: 24),
                if (unreadNotif > 0)
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      constraints:
                          const BoxConstraints(minWidth: 16, minHeight: 16),
                      decoration: const BoxDecoration(
                          color: AppTheme.notify, shape: BoxShape.circle),
                      child: Text(
                        unreadNotif > 9 ? '9+' : '$unreadNotif',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NotificationsScreen()),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: IndexedStack(index: _index, children: pages),
      floatingActionButton: _index <= 1
          ? FloatingActionButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CreateBubbleScreen()),
              ),
              child: const Icon(Icons.add_rounded, size: 28),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        labelBehavior: hideLabels
            ? NavigationDestinationLabelBehavior.alwaysHide
            : NavigationDestinationLabelBehavior.onlyShowSelected,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map_rounded),
            label: 'Map',
          ),
          const NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome_rounded),
            label: 'AI',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: unreadChat > 0,
              backgroundColor: AppTheme.chatPink,
              label: Text('$unreadChat'),
              child: const Icon(Icons.chat_bubble_outline_rounded),
            ),
            selectedIcon: Badge(
              isLabelVisible: unreadChat > 0,
              backgroundColor: AppTheme.chatPink,
              label: Text('$unreadChat'),
              child: const Icon(Icons.chat_bubble_rounded),
            ),
            label: 'Chats',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  String _titleFor(int i) =>
      ['Home', 'Map', 'Assistant', 'Chats', 'Profile'][i];
}
