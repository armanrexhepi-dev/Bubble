import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../models/enums.dart';
import '../../core/mobile_layout.dart';
import '../../theme/app_theme.dart';
import '../../widgets/bubble_card.dart';
import '../../widgets/place_card.dart';
import '../../widgets/post_card.dart';
import '../../widgets/safety_banner.dart';
import '../../widgets/section_header.dart';
import '../bubble/bubble_detail_screen.dart';
import '../business/business_profile_screen.dart';
import '../filters/filters_screen.dart';
import '../safety/safety_center_screen.dart';
import '../social/user_profile_screen.dart';
import '../tourist/tourist_mode_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
    final user = appState.user;

    return RefreshIndicator(
      onRefresh: () async {
        if (appState.locationEnabled) appState.refreshLocation();
      },
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                  MobileLayout.padH, 0, MobileLayout.padH, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (user != null)
                    Text('Hey ${user.firstName} 👋',
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const _LocationCard(),
                  const SizedBox(height: 12),
                  SafetyBanner(
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SafetyCenterScreen()))),
                  const SizedBox(height: 12),
                  const _MoodRow(),
                  if (user?.isTouristMode == true ||
                      user?.role == UserRole.tourist)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading:
                          const Icon(Icons.flight, color: AppTheme.primary),
                      title: const Text('Tourist Mode'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const TouristModeScreen())),
                    ),
                  Row(
                    children: [
                      const Expanded(child: SectionHeader(title: 'Near you')),
                      TextButton(
                        onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const FiltersScreen())),
                        child: const Text('Filters'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding:
                    const EdgeInsets.symmetric(horizontal: MobileLayout.padH),
                itemCount: appState.nearYou.length,
                itemBuilder: (_, i) {
                  final p = appState.nearYou[i];
                  final cardW = MediaQuery.sizeOf(context).width * 0.44;
                  return SizedBox(
                    width: cardW.clamp(140.0, 170.0),
                    child: Card(
                      margin: const EdgeInsets.only(right: 10),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    BusinessProfileScreen(placeId: p.id))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.network(p.imageUrl,
                                height: 90,
                                width: double.infinity,
                                fit: BoxFit.cover),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(p.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13)),
                                  Text('${p.distanceKm} km',
                                      style: const TextStyle(
                                          fontSize: 11,
                                          color: AppTheme.primary)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(MobileLayout.padH, 0,
                  MobileLayout.padH, MobileLayout.bottomNavClearance),
              child: Column(
                children: [
                  const SectionHeader(title: 'Community feed'),
                  ...appState.posts.map(
                    (post) => PostCard(
                      post: post,
                      onLike: () => appState.likePost(post.id),
                      onAuthorTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) =>
                                  UserProfileScreen(userId: post.authorId))),
                      onBubbleTap: post.linkedBubbleId != null
                          ? () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => BubbleDetailScreen(
                                      bubbleId: post.linkedBubbleId!)))
                          : null,
                    ),
                  ),
                  const SectionHeader(title: 'Open Bubbles'),
                  ...appState.openBubbles.map(
                    (b) => BubbleCard(
                      bubble: b,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) =>
                                  BubbleDetailScreen(bubbleId: b.id))),
                    ),
                  ),
                  const SectionHeader(title: 'Popular places'),
                  ...appState.places.take(3).map(
                        (p) => PlaceCard(
                          place: p,
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      BusinessProfileScreen(placeId: p.id))),
                        ),
                      ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LocationCard extends StatelessWidget {
  const _LocationCard();

  @override
  Widget build(BuildContext context) {
    final statusColor = appState.locationEnabled
        ? AppTheme.safe
        : appState.locationLoading
            ? AppTheme.chatBlue
            : AppTheme.warning;

    return Card(
      color: appState.locationEnabled
          ? AppTheme.accent.withValues(alpha: 0.12)
          : null,
      child: ListTile(
        leading: Icon(
          appState.locationEnabled
              ? Icons.near_me_rounded
              : appState.locationLoading
                  ? Icons.my_location_rounded
                  : Icons.location_off_rounded,
          color: statusColor,
        ),
        title: const Text('Real-time location',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        subtitle: Text(appState.locationEnabled
            ? 'Always on · suggestions sorted by your real location'
            : appState.locationLoading
                ? 'Getting your current GPS position...'
                : appState.locationError ??
                    'Location is requested automatically'),
        trailing: appState.locationLoading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Icon(Icons.circle, color: statusColor, size: 12),
      ),
    );
  }
}

class _MoodRow extends StatelessWidget {
  const _MoodRow();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: MoodType.values.map((m) {
          final selected = appState.selectedMood == m;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(m.label, style: const TextStyle(fontSize: 12)),
              selected: selected,
              selectedColor: AppTheme.primary.withValues(alpha: 0.2),
              onSelected: (_) => appState.setMood(m),
            ),
          );
        }).toList(),
      ),
    );
  }
}
