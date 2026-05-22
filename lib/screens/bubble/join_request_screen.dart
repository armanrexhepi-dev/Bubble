import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../theme/app_theme.dart';

class JoinRequestScreen extends StatelessWidget {
  const JoinRequestScreen({super.key, required this.bubbleId});

  final String bubbleId;

  @override
  Widget build(BuildContext context) {
    final bubble = appState.bubbleById(bubbleId)!;

    return Scaffold(
      appBar: AppBar(title: const Text('Join request')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Request to join "${bubble.title}"',
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text(
                'The host will review your profile, trust score, and verification. Group chat opens only after acceptance.'),
            const SizedBox(height: 16),
            ListTile(
                leading: const Icon(Icons.verified_user),
                title: const Text('Your trust score'),
                trailing: Text('${appState.user?.trustScore ?? 0}')),
            const ListTile(
                leading: Icon(Icons.shield),
                title: Text('Safety reminder'),
                subtitle: Text(
                    'Meet in public places only. Share your plan with someone you trust.')),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                appState.requestJoin(bubbleId);
                // Simulate instant accept for MVP demo
                appState.acceptJoin(bubbleId);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Accepted! Open the Chats tab 💬'),
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: AppTheme.chatPink,
                  ),
                );
              },
              child: const Text('Send join request'),
            ),
            const SizedBox(height: 12),
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel')),
          ],
        ),
      ),
    );
  }
}
