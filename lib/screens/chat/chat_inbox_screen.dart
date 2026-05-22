import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/app_state.dart';
import '../../models/social_models.dart';
import '../../theme/app_theme.dart';
import 'group_chat_screen.dart';

class ChatInboxScreen extends StatelessWidget {
  const ChatInboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    appState.syncJoinedChats();
    final threads = appState.chatThreads;
    final pending = appState.pendingJoinRequests;

    return threads.isEmpty && pending.isEmpty
        ? Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.chat_bubble_outline,
                    size: 64, color: AppTheme.primary.withValues(alpha: 0.4)),
                const SizedBox(height: 12),
                const Text('No group chats yet'),
                const Text('Join a Bubble — when accepted, it appears here!',
                    style:
                        TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
              ],
            ),
          )
        : ListView(
            padding: const EdgeInsets.all(12),
            children: [
              if (appState.unreadChats > 0)
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                        colors: [AppTheme.chatPink, AppTheme.primary]),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text('${appState.unreadChats} new message(s)',
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              if (pending.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [
                      AppTheme.notify.withValues(alpha: 0.2),
                      AppTheme.coral.withValues(alpha: 0.15)
                    ]),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text('${pending.length} join request(s) pending…',
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                ),
              ...threads.map((t) => _ChatTile(thread: t)),
            ],
          );
  }
}

class _ChatTile extends StatelessWidget {
  const _ChatTile({required this.thread});
  final ChatThread thread;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: thread.color.withValues(alpha: 0.08),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: thread.color,
          child: Text(thread.emoji, style: const TextStyle(fontSize: 22)),
        ),
        title: Text(thread.title,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(thread.lastMessage,
            maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(DateFormat.Hm().format(thread.updatedAt),
                style: const TextStyle(fontSize: 11)),
            if (thread.unread > 0)
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                    color: AppTheme.chatPink, shape: BoxShape.circle),
                child: Text('${thread.unread}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold)),
              ),
          ],
        ),
        onTap: () {
          appState.markChatRead(thread.bubbleId);
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => GroupChatScreen(bubbleId: thread.bubbleId)));
        },
      ),
    );
  }
}
