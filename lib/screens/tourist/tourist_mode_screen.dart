import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../assistant/assistant_screen.dart';
import '../assistant/itinerary_result_screen.dart';

class TouristModeScreen extends StatelessWidget {
  const TouristModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tourist Mode')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Explore Kosovo safely', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const Text('Curated routes, English-friendly picks, etiquette & transport help.', style: TextStyle(color: AppTheme.textSecondary)),
          const SizedBox(height: 16),
          ...MockData.touristRoutes.map((route) => Card(
                child: ListTile(
                  title: Text(route, style: const TextStyle(fontWeight: FontWeight.w500)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    final plan = appState.buildItinerary(route);
                    Navigator.push(context, MaterialPageRoute(builder: (_) => ItineraryResultScreen(plan: plan)));
                  },
                ),
              )),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.tips_and_updates),
            title: const Text('Local etiquette tips'),
            subtitle: const Text('Greeting, tipping, dress codes for cultural sites'),
            onTap: () => _showTips(context),
          ),
          ListTile(
            leading: const Icon(Icons.emergency),
            title: const Text('Emergency information'),
            subtitle: const Text('112 · Police · Tourist helpline (mock)'),
            onTap: () => _showTips(context, emergency: true),
          ),
          ListTile(
            leading: const Icon(Icons.chat),
            title: const Text('Ask a local / verified guides'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AssistantScreen())),
          ),
        ],
      ),
    );
  }

  void _showTips(BuildContext context, {bool emergency = false}) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(emergency ? 'Emergency' : 'Etiquette'),
        content: Text(
          emergency
              ? 'Call 112 for emergencies.\nShare your Bubble plan with someone you trust.\nMeet only in public venues.'
              : 'Respect religious sites · Ask before photographing people · Cash is common at smaller venues.',
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ),
    );
  }
}
