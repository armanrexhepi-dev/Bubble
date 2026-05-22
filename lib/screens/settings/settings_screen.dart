import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../onboarding/welcome_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
              title: const Text('Share plan with emergency contact'),
              value: false,
              onChanged: (_) {}),
          SwitchListTile(
              title: const Text('Temporary location while in Bubble'),
              value: false,
              onChanged: (_) {}),
          const ListTile(title: Text('Blocked users'), trailing: Text('0')),
          const ListTile(title: Text('Community rules')),
          ListTile(
            title: const Text('Sign out (reset demo)'),
            onTap: () {
              appState.user = null;
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                  (_) => false);
            },
          ),
        ],
      ),
    );
  }
}
