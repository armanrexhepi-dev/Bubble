import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import 'itinerary_result_screen.dart';

class AssistantScreen extends StatefulWidget {
  const AssistantScreen({super.key});

  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  final _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  void _ask(String text) {
    _query.text = text;
    final plan = appState.buildItinerary(text);
    Navigator.push(context, MaterialPageRoute(builder: (_) => ItineraryResultScreen(plan: plan)));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: AppTheme.brandGradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.auto_awesome_rounded, color: Colors.white),
                  SizedBox(height: 8),
                  Text('Ask Bubble anything', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('Get itineraries, costs, routes, safety notes & open Bubbles to join.', style: TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _query,
              decoration: InputDecoration(
                hintText: 'e.g. Tourist in Prishtina, traditional food…',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward_rounded),
                  onPressed: () {
                    if (_query.text.trim().isNotEmpty) _ask(_query.text.trim());
                  },
                ),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            const Text('Try asking', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            ...MockData.assistantPrompts.map(
              (p) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(p, style: const TextStyle(fontSize: 14)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _ask(p),
                ),
              ),
            ),
          ],
        ),
    );
  }
}
