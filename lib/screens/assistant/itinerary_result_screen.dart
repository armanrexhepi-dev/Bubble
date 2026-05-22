import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../models/place.dart';
import '../../theme/app_theme.dart';
import '../../utils/maps_launcher.dart';
import '../bubble/bubble_detail_screen.dart';

class ItineraryResultScreen extends StatelessWidget {
  const ItineraryResultScreen({super.key, required this.plan});

  final ItineraryPlan plan;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your itinerary')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(plan.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(plan.summary, style: const TextStyle(color: AppTheme.textSecondary)),
          const SizedBox(height: 12),
          Row(
            children: [
              _Stat('€${plan.totalCostEur.toStringAsFixed(0)}', 'Est. cost'),
              const SizedBox(width: 16),
              _Stat('${plan.totalWalkMinutes} min', 'Walking'),
            ],
          ),
          const SizedBox(height: 20),
          ...plan.stops.map((s) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(child: Text('${s.order}')),
                  title: Text(s.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text('${s.placeName}\n${s.subtitle}${s.safetyNote != null ? '\n🛡️ ${s.safetyNote}' : ''}'),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(Icons.directions),
                    onPressed: () => MapsLauncher.openDirections(lat: s.lat, lng: s.lng, label: s.placeName),
                  ),
                ),
              )),
          const Text('Safety notes', style: TextStyle(fontWeight: FontWeight.w600)),
          ...plan.safetyNotes.map((n) => ListTile(dense: true, leading: const Icon(Icons.shield_outlined, size: 18), title: Text(n, style: const TextStyle(fontSize: 13)))),
          if (plan.suggestedBubbleIds.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Text('Open Bubbles you can join', style: TextStyle(fontWeight: FontWeight.w600)),
            ...plan.suggestedBubbleIds.map((id) {
              final b = appState.bubbleById(id);
              if (b == null) return const SizedBox.shrink();
              return ListTile(
                title: Text(b.title),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BubbleDetailScreen(bubbleId: id))),
              );
            }),
          ],
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              if (plan.stops.isNotEmpty) {
                MapsLauncher.openRoute(stops: plan.stops.map((s) => MapEntry(s.lat, s.lng)).toList());
              }
            },
            icon: const Icon(Icons.map_rounded),
            label: const Text('Open full route in Google Maps'),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label);
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary)),
        Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
      ],
    );
  }
}
