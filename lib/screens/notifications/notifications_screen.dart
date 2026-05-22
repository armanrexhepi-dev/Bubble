import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/app_state.dart';
import '../../models/social_models.dart';
import '../../theme/app_theme.dart';
import '../bubble/bubble_detail_screen.dart';
import '../chat/group_chat_screen.dart';
import '../social/user_profile_screen.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  Color _colorFor(NotificationType type) {
    return switch (type) {
      NotificationType.joinAccepted => AppTheme.chatGreen,
      NotificationType.friendRequest ||
      NotificationType.friendAccepted =>
        AppTheme.chatBlue,
      NotificationType.vouch => AppTheme.primary,
      NotificationType.review => AppTheme.safe,
      NotificationType.nearYou => AppTheme.accent,
      _ => AppTheme.notify,
    };
  }

  IconData _iconFor(NotificationType type) {
    return switch (type) {
      NotificationType.joinAccepted => Icons.check_circle_rounded,
      NotificationType.friendRequest => Icons.person_add_rounded,
      NotificationType.friendAccepted => Icons.people_rounded,
      NotificationType.vouch => Icons.verified_rounded,
      NotificationType.review => Icons.star_rounded,
      NotificationType.nearYou => Icons.near_me_rounded,
      _ => Icons.notifications_rounded,
    };
  }

  @override
  Widget build(BuildContext context) {
    final list = appState.notifications;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
              onPressed: appState.markAllNotificationsRead,
              child: const Text('Mark all read')),
        ],
      ),
      body: list.isEmpty
          ? const Center(child: Text('No notifications yet'))
          : ListView.builder(
              itemCount: list.length,
              itemBuilder: (_, i) {
                final n = list[i];
                final color = _colorFor(n.type);
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  color: n.isRead ? null : color.withValues(alpha: 0.12),
                  child: ListTile(
                    leading: CircleAvatar(
                        backgroundColor: color.withValues(alpha: 0.2),
                        child: Icon(_iconFor(n.type), color: color)),
                    title: Text(n.title,
                        style: TextStyle(
                            fontWeight: n.isRead
                                ? FontWeight.normal
                                : FontWeight.bold)),
                    subtitle: Text(
                        '${n.body}\n${DateFormat.MMMd().add_Hm().format(n.createdAt)}',
                        style: const TextStyle(fontSize: 12)),
                    isThreeLine: true,
                    onTap: () {
                      appState.markNotificationRead(n.id);
                      if (n.bubbleId != null) {
                        if (appState.joinedBubbleIds.contains(n.bubbleId)) {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      GroupChatScreen(bubbleId: n.bubbleId!)));
                        } else {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => BubbleDetailScreen(
                                      bubbleId: n.bubbleId!)));
                        }
                      } else if (n.userId != null) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    UserProfileScreen(userId: n.userId!)));
                      }
                    },
                  ),
                );
              },
            ),
    );
  }
}
