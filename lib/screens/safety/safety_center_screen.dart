import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import 'report_screen.dart';

class SafetyCenterScreen extends StatelessWidget {
  const SafetyCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Safety center')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Your safety toolkit',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          const _Tile(Icons.verified_user, 'Verification',
              'ID, phone, email & selfie (simulated in MVP)'),
          const _Tile(Icons.place, 'Public places only',
              'Private homes blocked for public Bubbles'),
          const _Tile(Icons.share, 'Share my plan',
              'Send itinerary & Bubble to emergency contact'),
          const _Tile(Icons.location_on, 'Temporary location sharing',
              'Optional during active plans'),
          const _Tile(Icons.flag, 'Report & block',
              'Quick review for harassment, fake ID, minors'),
          ListTile(
            leading: const Icon(Icons.report, color: AppTheme.danger),
            title: const Text('Submit a report'),
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ReportScreen())),
          ),
          const Divider(),
          const Text('Community rules',
              style: TextStyle(fontWeight: FontWeight.w600)),
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              '• No dating-app behavior — real-life plans only\n'
              '• Meet in verified or public venues\n'
              '• Under-18 and 18+ feeds are separated\n'
              '• Repeated reports → account ban',
              style: TextStyle(height: 1.6, color: AppTheme.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.icon, this.title, this.subtitle);
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primary),
      title: Text(title),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
    );
  }
}
