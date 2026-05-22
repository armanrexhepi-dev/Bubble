import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../models/user_profile.dart';
import '../../theme/app_theme.dart';
import '../../widgets/profile_avatar.dart';
import '../../widgets/verified_badge.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key, required this.userId});

  final String userId;

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  @override
  void initState() {
    super.initState();
    appState.addListener(_u);
  }

  @override
  void dispose() {
    appState.removeListener(_u);
    super.dispose();
  }

  void _u() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final u = appState.userById(widget.userId);
    if (u == null) {
      return const Scaffold(body: Center(child: Text('User not found')));
    }
    final isMe = u.id == appState.user?.id;
    final mutual = appState.mutualFriendsCount(u.id);

    return Scaffold(
      appBar: AppBar(title: Text(isMe ? 'My profile' : u.displayName)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
              child: ProfileAvatar(
                  url: u.avatarUrl, radius: 50, showBorder: true)),
          const SizedBox(height: 12),
          Center(
              child: Text(u.displayName,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold))),
          if (u.isVerified)
            const Center(
                child: Padding(
                    padding: EdgeInsets.only(top: 6), child: VerifiedBadge())),
          const SizedBox(height: 8),
          Text(u.bio,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppTheme.textSecondary)),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 6,
            children: u.languages
                .map((l) =>
                    Chip(label: Text(l, style: const TextStyle(fontSize: 11))))
                .toList(),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _Stat('${u.friendCount}', 'Friends', () => _showFriends(context, u)),
              _Stat('${u.reviewCount}', 'Reviews'),
              _Stat(u.safetyScore > 0 ? u.safetyScore.toStringAsFixed(1) : '—',
                  'Safety'),
            ],
          ),
          if (mutual > 0)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Center(
                  child: Text('$mutual friends in common',
                      style: const TextStyle(
                          color: AppTheme.chatBlue,
                          fontWeight: FontWeight.w600))),
            ),
          if (u.vouches.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Vouched by trusted user',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(
                      '${u.vouches.first.voucherName}: ${u.vouches.first.message}',
                      style: const TextStyle(fontSize: 13)),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text('Safety: ${u.safetyLabel}',
              style: const TextStyle(fontWeight: FontWeight.w600)),
          ...u.safetyReviews.map((r) => ListTile(
                dense: true,
                leading:
                    const Icon(Icons.star, color: AppTheme.warning, size: 18),
                title: Text('${r.safetyRating}★ · ${r.reviewerName}'),
                subtitle: Text(r.comment),
              )),
          if (!isMe) ...[
            const SizedBox(height: 12),
            if (!appState.isFriend(u.id))
              ElevatedButton(
                onPressed: appState.friendRequestSent(u.id)
                    ? null
                    : () => appState.addFriendInstant(u.id),
                child: Text(appState.friendRequestSent(u.id)
                    ? 'Request sent'
                    : 'Add friend'),
              ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => _showReviewDialog(context, u),
              child: const Text('Leave safety review'),
            ),
            if (appState.user?.canVouchOthers == true && u.reviewCount == 0)
              TextButton(
                onPressed: () {
                  appState.vouchForUser(
                      u.id, 'I met them — trustworthy for public meetups.');
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Vouch sent!')));
                },
                child: const Text('Vouch for this new user'),
              ),
          ],
        ],
      ),
    );
  }

  void _showReviewDialog(BuildContext context, UserProfile u) {
    double rating = 5;
    final comment = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('Review ${u.firstName}\'s safety'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(rating.toStringAsFixed(1),
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              Slider(
                  value: rating,
                  min: 1,
                  max: 5,
                  divisions: 8,
                  label: rating.toStringAsFixed(1),
                  onChanged: (v) => setDialogState(() => rating = v)),
              TextField(
                  controller: comment,
                  decoration: const InputDecoration(
                      hintText: 'How safe was it to meet them?')),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel')),
            TextButton(
              onPressed: () {
                appState.addProfileReview(
                    u.id,
                    rating,
                    comment.text.trim().isEmpty
                        ? 'No comment'
                        : comment.text.trim());
                Navigator.pop(ctx);
              },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  void _showFriends(BuildContext context, UserProfile u) {
    final friends =
        u.friendIds.map((id) => appState.userById(id)).whereType<UserProfile>().toList();
    showModalBottomSheet(
      context: context,
      builder: (_) => ListView(
        children: [
          Padding(
              padding: const EdgeInsets.all(16),
              child: Text('${u.firstName}\'s friends',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          if (friends.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('No friends to show yet.'),
            ),
          ...friends.map((f) {
            final mutual = appState.mutualFriendsCount(f.id);
            return ListTile(
              leading: ProfileAvatar(url: f.avatarUrl, radius: 20),
              title: Text(f.displayName),
              subtitle:
                  Text(mutual > 0 ? '$mutual mutual friends' : f.bio, maxLines: 1, overflow: TextOverflow.ellipsis),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => UserProfileScreen(userId: f.id)));
              },
            );
          }),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.v, this.l, [this.onTap]);
  final String v;
  final String l;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(children: [
        Text(v,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(l, style: const TextStyle(fontSize: 12))
      ]),
    );
  }
}
