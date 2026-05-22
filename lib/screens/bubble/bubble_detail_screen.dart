import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/app_state.dart';
import '../../theme/app_theme.dart';
import '../../utils/maps_launcher.dart';
import '../../widgets/verified_badge.dart';
import '../chat/group_chat_screen.dart';
import 'join_request_screen.dart';

class BubbleDetailScreen extends StatelessWidget {
  const BubbleDetailScreen({super.key, required this.bubbleId});

  final String bubbleId;

  @override
  Widget build(BuildContext context) {
    final bubble = appState.bubbleById(bubbleId);
    if (bubble == null) {
      return const Scaffold(body: Center(child: Text('Bubble not found')));
    }

    final joined = appState.joinedBubbleIds.contains(bubbleId);
    final pending = appState.pendingJoinRequests.contains(bubbleId);
    final canJoin = appState.canJoinBubble(bubble);

    return Scaffold(
      appBar: AppBar(title: const Text('Bubble details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(bubble.category.icon, color: bubble.category.color, size: 32),
                const SizedBox(width: 12),
                Expanded(child: Text(bubble.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
              ],
            ),
            const SizedBox(height: 12),
            Text(bubble.description, style: const TextStyle(color: AppTheme.textSecondary, height: 1.4)),
            const SizedBox(height: 16),
            _InfoRow(Icons.person, 'Host ${bubble.hostName} · Trust ${bubble.hostTrustScore}'),
            if (bubble.hostVerified) const Padding(padding: EdgeInsets.only(top: 8), child: VerifiedBadge()),
            _InfoRow(Icons.place, bubble.locationName),
            _InfoRow(Icons.schedule, DateFormat('EEEE, MMM d · HH:mm').format(bubble.startTime)),
            _InfoRow(Icons.groups, '${bubble.currentParticipants}/${bubble.maxParticipants} joined · Ages ${bubble.minAge}–${bubble.maxAge}'),
            if (bubble.estimatedCostEur != null) _InfoRow(Icons.euro, '~€${bubble.estimatedCostEur!.toStringAsFixed(0)} estimated'),
            _InfoRow(Icons.shield, bubble.safetyFromReviews),
            _InfoRow(Icons.public, 'Public place only · ${bubble.hostReviewCount} host reviews'),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () => MapsLauncher.openDirections(lat: bubble.lat, lng: bubble.lng, label: bubble.locationName),
              icon: const Icon(Icons.directions_rounded),
              label: const Text('Route · Open in Google Maps'),
            ),
            const SizedBox(height: 24),
            if (joined)
              ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GroupChatScreen(bubbleId: bubbleId))),
                child: const Text('Open group chat'),
              )
            else if (pending)
              const Chip(label: Text('Join request pending…'))
            else
              ElevatedButton(
                onPressed: canJoin
                    ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => JoinRequestScreen(bubbleId: bubbleId)))
                    : null,
                child: Text(canJoin ? 'Request to join' : 'Cannot join (verify or age limit)'),
              ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.icon, this.text);
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppTheme.textSecondary),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}
