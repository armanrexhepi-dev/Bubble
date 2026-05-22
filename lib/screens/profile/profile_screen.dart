import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../models/enums.dart';
import '../../models/user_profile.dart';
import '../../theme/app_theme.dart';
import '../../widgets/profile_avatar.dart';
import '../safety/safety_center_screen.dart';
import '../settings/settings_screen.dart';
import '../social/user_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = appState.user;
    if (user == null) return const Center(child: Text('Not logged in'));

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(
          child: GestureDetector(
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => UserProfileScreen(userId: user.id))),
            child: ProfileAvatar(
                url: user.avatarUrl, radius: 48, showBorder: true),
          ),
        ),
        const SizedBox(height: 12),
        Center(
            child: Text(user.displayName,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold))),
        Center(
            child: Text(user.bio,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppTheme.textSecondary))),
        const SizedBox(height: 8),
        Center(
          child: Wrap(
            spacing: 6,
            children: [
              ...user.interests.map((c) => Chip(
                  label: Text(
                      c == BubbleCategory.other && user.otherInterest != null
                          ? user.otherInterest!
                          : c.label,
                      style: const TextStyle(fontSize: 11)))),
              ...user.languages.map((l) => Chip(
                  avatar: const Icon(Icons.language, size: 14),
                  label: Text(l, style: const TextStyle(fontSize: 11)))),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _TapStat(
                '${user.friendCount}', 'Friends', () => _showFriends(context)),
            _TapStat(
                '${user.reviewCount}',
                'Reviews',
                () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => UserProfileScreen(userId: user.id)))),
            _TapStat(
                user.safetyScore > 0
                    ? user.safetyScore.toStringAsFixed(1)
                    : '—',
                'Safety',
                () {}),
          ],
        ),
        const SizedBox(height: 16),
        SwitchListTile(
          title: const Text('Dark mode'),
          value: appState.isDarkMode,
          activeThumbColor: AppTheme.safe,
          activeTrackColor: AppTheme.chatBlue.withValues(alpha: 0.65),
          inactiveThumbColor: AppTheme.safe,
          inactiveTrackColor: AppTheme.textSecondary.withValues(alpha: 0.25),
          onChanged: (_) => appState.toggleDarkMode(),
        ),
        ListTile(
          leading: Icon(
            appState.locationEnabled
                ? Icons.near_me_rounded
                : appState.locationLoading
                    ? Icons.my_location_rounded
                    : Icons.location_off_rounded,
            color: appState.locationEnabled
                ? AppTheme.safe
                : appState.locationLoading
                    ? AppTheme.chatBlue
                    : AppTheme.warning,
          ),
          title: const Text('Real-time location'),
          subtitle: Text(appState.locationLoading
              ? 'Getting your current GPS position...'
              : appState.locationError ??
                  'Always on for Near you & map distances'),
          trailing: appState.locationLoading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Icon(
                  Icons.circle,
                  size: 12,
                  color: appState.locationEnabled
                      ? AppTheme.safe
                      : AppTheme.warning,
                ),
        ),
        ListTile(
          leading: const Icon(Icons.person_rounded, color: AppTheme.primary),
          title: const Text('View full profile'),
          onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => UserProfileScreen(userId: user.id))),
        ),
        ListTile(
          leading: const Icon(Icons.people_rounded, color: AppTheme.chatBlue),
          title: const Text('Find friends'),
          subtitle: const Text('See posts & mutual friends'),
          onTap: () => _showDiscover(context),
        ),
        ListTile(
          leading: const Icon(Icons.shield_rounded),
          title: const Text('Safety center'),
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const SafetyCenterScreen())),
        ),
        ListTile(
          leading: const Icon(Icons.settings_outlined),
          title: const Text('Settings'),
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const SettingsScreen())),
        ),
      ],
    );
  }

  void _showFriends(BuildContext context) {
    final friends = appState.user!.friendIds
        .map((id) => appState.userById(id))
        .whereType<UserProfile>()
        .toList();
    showModalBottomSheet(
      context: context,
      builder: (_) => ListView(
        children: [
          const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Friends',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          ...friends.map((f) => ListTile(
                leading: ProfileAvatar(url: f.avatarUrl, radius: 20),
                title: Text(f.displayName),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => UserProfileScreen(userId: f.id)));
                },
              )),
        ],
      ),
    );
  }

  void _showDiscover(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => ListView(
        children: [
          const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Discover people',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          ...appState.discoverUsers.map((u) {
            final mutual = appState.mutualFriendsCount(u.id);
            return ListTile(
              leading: ProfileAvatar(url: u.avatarUrl, radius: 22),
              title: Text(u.displayName),
              subtitle: Text(mutual > 0 ? '$mutual mutual friends' : u.bio,
                  maxLines: 1, overflow: TextOverflow.ellipsis),
              trailing: appState.isFriend(u.id)
                  ? const Icon(Icons.check, color: AppTheme.safe)
                  : TextButton(
                      child: const Text('Add'),
                      onPressed: () => appState.addFriendInstant(u.id)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => UserProfileScreen(userId: u.id)));
              },
            );
          }),
        ],
      ),
    );
  }
}

class _TapStat extends StatelessWidget {
  const _TapStat(this.v, this.l, this.onTap);
  final String v;
  final String l;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(children: [
        Text(v,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Text(l, style: const TextStyle(fontSize: 12))
      ]),
    );
  }
}
