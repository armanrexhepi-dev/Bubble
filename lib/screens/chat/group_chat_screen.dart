import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/app_state.dart';
import '../../models/place.dart';
import '../../theme/app_theme.dart';
import '../safety/report_screen.dart';

class GroupChatScreen extends StatefulWidget {
  const GroupChatScreen({super.key, required this.bubbleId});

  final String bubbleId;

  @override
  State<GroupChatScreen> createState() => _GroupChatScreenState();
}

class _GroupChatScreenState extends State<GroupChatScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    if (_controller.text.trim().isEmpty) return;
    final user = appState.user!;
    final msgs = appState.chats[widget.bubbleId]!;
    msgs.add(ChatMessage(
      id: 'm${msgs.length}',
      senderId: user.id,
      senderName: user.firstName,
      text: _controller.text.trim(),
      sentAt: DateTime.now(),
    ));
    _controller.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final bubble = appState.bubbleById(widget.bubbleId);
    final messages = appState.chats[widget.bubbleId] ?? [];
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(bubble?.title ?? 'Chat', style: const TextStyle(fontSize: 16)),
            const Text('Expires after plan ends',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.normal)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.flag_outlined),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ReportScreen())),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            color: AppTheme.safe.withValues(alpha: isDark ? 0.18 : 0.08),
            child: Text(
                '🛡️ Public meetup only · Report harassment · Block available in settings',
                style: TextStyle(
                    fontSize: 11,
                    color: isDark ? Colors.white : AppTheme.textPrimary)),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final m = messages[i];
                if (m.isSystem) {
                  return Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF1E2230)
                              : AppTheme.surface,
                          borderRadius: BorderRadius.circular(12)),
                      child: Text(m.text,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 12,
                              color: isDark
                                  ? Colors.white70
                                  : AppTheme.textSecondary)),
                    ),
                  );
                }
                final isMe = m.senderId == appState.user?.id;
                return Align(
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    constraints: BoxConstraints(
                        maxWidth: MediaQuery.sizeOf(context).width * 0.75),
                    decoration: BoxDecoration(
                      color:
                          isMe ? AppTheme.primary : Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(14),
                      border: isMe
                          ? null
                          : Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isMe)
                          Text(m.senderName,
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: isMe
                                      ? Colors.white70
                                      : AppTheme.textSecondary)),
                        Text(m.text,
                            style: TextStyle(
                                color: isMe
                                    ? Colors.white
                                    : Theme.of(context).colorScheme.onSurface)),
                        Text(DateFormat.Hm().format(m.sentAt),
                            style: TextStyle(
                                fontSize: 10,
                                color: isMe
                                    ? Colors.white54
                                    : AppTheme.textSecondary)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                    child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                            hintText: 'Message the group…'))),
                IconButton(
                    onPressed: _send,
                    icon: const Icon(Icons.send_rounded,
                        color: AppTheme.primary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
