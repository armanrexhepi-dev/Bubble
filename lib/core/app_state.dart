import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/bubble_plan.dart';
import '../models/enums.dart';
import '../models/place.dart';
import '../models/social_models.dart';
import '../models/user_profile.dart';
import '../services/distance_service.dart';
import '../services/itinerary_service.dart';
import '../services/location_service.dart';
import '../theme/app_theme.dart';

final appState = AppState();

class AppState extends ChangeNotifier {
  UserProfile? user;
  bool isDarkMode = false;
  bool locationEnabled = false;
  bool locationLoading = false;
  String? locationError;

  final List<String> joinedBubbleIds = [];
  final Map<String, List<ChatMessage>> chats = {};
  final List<ChatThread> chatThreads = [];
  final List<String> pendingJoinRequests = [];
  final List<String> sentFriendRequests = [];
  final List<SocialPost> posts = MockData.posts();
  final List<BubblePlan> createdBubbles = [];
  final List<AppNotification> notifications = [];

  MoodType? selectedMood;
  final Set<VibeTag> activeFilters = {};
  String? lastItineraryQuery;
  ItineraryPlan? _lastPlan;

  List<UserProfile> get discoverUsers =>
      MockData.allUsers.where((u) => u.id != user?.id).toList();

  double get userLat => LocationService.userLat;
  double get userLng => LocationService.userLng;

  int get unreadNotifications => notifications.where((n) => !n.isRead).length;
  int get unreadChats => chatThreads.fold(0, (s, t) => s + t.unread);

  List<Place> get places {
    final list = MockData.places(mode: user?.appMode ?? AppMode.adult);
    for (final p in list) {
      DistanceService.applyDistance(p, userLat, userLng);
    }
    var result = _filterPlaces(list);
    result.sort((a, b) => (a.distanceKm ?? 99).compareTo(b.distanceKm ?? 99));
    return result;
  }

  List<Place> get nearYou => places.take(4).toList();

  List<BubblePlan> get openBubbles {
    final list = [
      ...createdBubbles,
      ...MockData.bubbles(mode: user?.appMode ?? AppMode.adult),
    ];
    return list.where((b) {
      if (user == null) return true;
      if (user!.isStudentMode) {
        return b.appMode == AppMode.student || b.maxAge <= 17;
      }
      if (b.appMode == AppMode.student && b.minAge < 18) return false;
      return true;
    }).toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
  }

  ItineraryPlan? get lastItinerary => _lastPlan;

  void setUser(UserProfile profile) {
    user = profile;
    _syncFriendsWithMockUsers();
    _pushNotification(
      title: 'Welcome to Bubble!',
      body: 'Real-time location is used for suggestions near you.',
      type: NotificationType.nearYou,
    );
    notifyListeners();
    setLocationEnabled(true);
  }

  void _syncFriendsWithMockUsers() {
    if (user == null) return;
    for (final u in MockData.allUsers) {
      if (u.friendIds.contains('me')) {
        if (!user!.friendIds.contains(u.id)) user!.friendIds.add(u.id);
      }
    }
  }

  void toggleDarkMode() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }

  void setLocationEnabled(bool value) {
    locationLoading = value;
    locationError = null;
    notifyListeners();

    LocationService.setEnabled(value).then((enabled) {
      locationEnabled = enabled;
      locationLoading = false;
      locationError = LocationService.error;
      if (enabled) {
        _pushNotification(
          title: 'Location on',
          body: 'Showing places & Bubbles near your real location.',
          type: NotificationType.nearYou,
        );
      }
      notifyListeners();
    });
  }

  void refreshLocation() {
    if (!locationEnabled) return;
    LocationService.refresh().then((_) {
      locationError = LocationService.error;
      notifyListeners();
    });
  }

  void setMood(MoodType mood) {
    selectedMood = mood;
    notifyListeners();
  }

  void toggleFilter(VibeTag tag) {
    activeFilters.contains(tag)
        ? activeFilters.remove(tag)
        : activeFilters.add(tag);
    notifyListeners();
  }

  void clearFilters() {
    activeFilters.clear();
    notifyListeners();
  }

  List<Place> _filterPlaces(List<Place> list) {
    if (activeFilters.isEmpty) return list;
    return list
        .where((p) => p.vibes.any((v) => activeFilters.contains(v)))
        .toList();
  }

  UserProfile? userById(String id) {
    if (id == user?.id) return user;
    try {
      return MockData.allUsers.firstWhere((u) => u.id == id);
    } catch (_) {
      return null;
    }
  }

  int mutualFriendsCount(String otherId) {
    if (user == null) return 0;
    final other = userById(otherId);
    if (other == null) return 0;
    return user!.friendIds.where((id) => other.friendIds.contains(id)).length;
  }

  bool isFriend(String id) => user?.friendIds.contains(id) ?? false;
  bool friendRequestSent(String id) => sentFriendRequests.contains(id);

  void sendFriendRequest(String targetId) {
    if (user == null || targetId == user!.id) return;
    if (!sentFriendRequests.contains(targetId)) {
      sentFriendRequests.add(targetId);
      _pushNotification(
        title: 'Friend request sent',
        body:
            'Waiting for ${userById(targetId)?.firstName ?? "user"} to accept.',
        type: NotificationType.friendRequest,
        userId: targetId,
      );
      notifyListeners();
    }
  }

  void acceptFriendRequest(String targetId) {
    if (user == null) return;
    if (!user!.friendIds.contains(targetId)) user!.friendIds.add(targetId);
    final other = userById(targetId);
    if (other != null && !other.friendIds.contains(user!.id)) {
      other.friendIds.add(user!.id);
    }
    sentFriendRequests.remove(targetId);
    _pushNotification(
      title: 'New friend!',
      body: 'You and ${other?.firstName ?? "someone"} are now friends.',
      type: NotificationType.friendAccepted,
      userId: targetId,
    );
    notifyListeners();
  }

  void addFriendInstant(String targetId) {
    sendFriendRequest(targetId);
    acceptFriendRequest(targetId);
  }

  void likePost(String postId) {
    final p = posts.firstWhere((x) => x.id == postId);
    p.likedByMe = !p.likedByMe;
    p.likes += p.likedByMe ? 1 : -1;
    notifyListeners();
  }

  void publishBubble({
    required String title,
    required String description,
    required String locationName,
    required BubbleCategory category,
    required int maxParticipants,
  }) {
    final host = user;
    if (host == null) return;
    final bubble = BubblePlan(
      id: 'user_bubble_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      description: description,
      category: category,
      locationName: locationName,
      lat: userLat,
      lng: userLng,
      startTime: DateTime.now().add(const Duration(hours: 2)),
      hostId: host.id,
      hostName: '${host.firstName} ${host.surname[0]}.',
      hostTrustScore: host.trustScore,
      hostVerified: host.isVerified,
      hostSafetyScore: host.safetyScore,
      hostReviewCount: host.reviewCount,
      maxParticipants: maxParticipants,
      currentParticipants: 1,
      minAge: host.isStudentMode ? 13 : 18,
      maxAge: host.isStudentMode ? 17 : 99,
      requiresVerification: false,
      isPublicPlace: true,
      appMode: host.appMode,
    );
    createdBubbles.insert(0, bubble);
    posts.insert(
      0,
      SocialPost(
        id: 'post_${bubble.id}',
        authorId: host.id,
        authorName: host.displayName,
        authorAvatarUrl: host.avatarUrl,
        text: 'I just posted a Bubble: ${bubble.title}',
        createdAt: DateTime.now(),
        linkedBubbleId: bubble.id,
      ),
    );
    _pushNotification(
      title: 'Bubble published',
      body: bubble.title,
      type: NotificationType.newPost,
      bubbleId: bubble.id,
    );
    notifyListeners();
  }

  void addProfileReview(String targetId, double rating, String comment) {
    if (user == null) return;
    final review = ProfileReview(
      id: 'rev_${DateTime.now().millisecondsSinceEpoch}',
      reviewerId: user!.id,
      reviewerName: user!.displayName,
      targetUserId: targetId,
      safetyRating: rating,
      comment: comment,
      createdAt: DateTime.now(),
    );
    final target = userById(targetId);
    if (target != null) {
      target.safetyReviews.add(review);
      _pushNotification(
        title: 'New safety review',
        body: '${user!.firstName} rated your meetup safety $rating★',
        type: NotificationType.review,
        userId: targetId,
      );
    }
    notifyListeners();
  }

  void vouchForUser(String targetId, String message) {
    if (user == null || !user!.canVouchOthers) return;
    final target = userById(targetId);
    if (target == null || target.reviewCount > 0) return;
    target.vouches.add(Vouch(
      id: 'v_${DateTime.now().millisecondsSinceEpoch}',
      voucherId: user!.id,
      voucherName: user!.displayName,
      targetUserId: targetId,
      message: message,
      createdAt: DateTime.now(),
    ));
    _pushNotification(
      title: 'You were vouched!',
      body: 'Vouched by ${user!.displayName}',
      type: NotificationType.vouch,
      userId: targetId,
    );
    notifyListeners();
  }

  bool canJoinBubble(BubblePlan bubble) {
    if (user == null) return false;
    if (bubble.isFull) return false;
    if (bubble.requiresVerification && !user!.isVerified) return false;
    if (user!.age < bubble.minAge || user!.age > bubble.maxAge) return false;
    if (user!.isStudentMode && bubble.category == BubbleCategory.nightlife) {
      return false;
    }
    return true;
  }

  void requestJoin(String bubbleId) {
    if (!pendingJoinRequests.contains(bubbleId)) {
      pendingJoinRequests.add(bubbleId);
      notifyListeners();
    }
  }

  void acceptJoin(String bubbleId) {
    pendingJoinRequests.remove(bubbleId);
    if (joinedBubbleIds.contains(bubbleId)) {
      _ensureChatForBubble(bubbleId);
      notifyListeners();
      return;
    }

    joinedBubbleIds.add(bubbleId);
    final bubble = openBubbles.firstWhere((b) => b.id == bubbleId);
    bubble.currentParticipants++;

    chats[bubbleId] = [
      ChatMessage(
        id: 'sys1',
        senderId: 'system',
        senderName: 'Bubble',
        text: '🎉 You\'re in! Chat expires after the plan. Public meetup only.',
        sentAt: DateTime.now(),
        isSystem: true,
      ),
      ChatMessage(
        id: 'm1',
        senderId: bubble.hostId,
        senderName: bubble.hostName,
        text: 'Welcome! See you at ${bubble.locationName}.',
        sentAt: DateTime.now(),
      ),
    ];

    final colorIndex = chatThreads.length % AppTheme.chatColors.length;
    chatThreads.insert(
      0,
      ChatThread(
        bubbleId: bubbleId,
        title: bubble.title,
        emoji: '💬',
        color: AppTheme.chatColors[colorIndex],
        lastMessage: 'You joined the group',
        updatedAt: DateTime.now(),
        unread: 2,
      ),
    );

    _pushNotification(
      title: 'Join request accepted!',
      body: bubble.title,
      type: NotificationType.joinAccepted,
      bubbleId: bubbleId,
    );
    notifyListeners();
  }

  void markChatRead(String bubbleId) {
    final t = chatThreads.where((x) => x.bubbleId == bubbleId).firstOrNull;
    if (t != null) t.unread = 0;
    notifyListeners();
  }

  void syncJoinedChats() {
    for (final bubbleId in joinedBubbleIds) {
      _ensureChatForBubble(bubbleId);
    }
  }

  void _ensureChatForBubble(String bubbleId) {
    final bubble = bubbleById(bubbleId);
    if (bubble == null) return;

    chats.putIfAbsent(
      bubbleId,
      () => [
        ChatMessage(
          id: 'sys1',
          senderId: 'system',
          senderName: 'Bubble',
          text: 'You are in! Chat expires after the plan. Public meetup only.',
          sentAt: DateTime.now(),
          isSystem: true,
        ),
        ChatMessage(
          id: 'm1',
          senderId: bubble.hostId,
          senderName: bubble.hostName,
          text: 'Welcome! See you at ${bubble.locationName}.',
          sentAt: DateTime.now(),
        ),
      ],
    );

    if (chatThreads.any((t) => t.bubbleId == bubbleId)) return;
    final colorIndex = chatThreads.length % AppTheme.chatColors.length;
    chatThreads.insert(
      0,
      ChatThread(
        bubbleId: bubbleId,
        title: bubble.title,
        emoji: 'Chat',
        color: AppTheme.chatColors[colorIndex],
        lastMessage: 'You joined the group',
        updatedAt: DateTime.now(),
        unread: 2,
      ),
    );
  }

  void markAllNotificationsRead() {
    for (final n in notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }

  void markNotificationRead(String notificationId) {
    final n = notifications.where((x) => x.id == notificationId).firstOrNull;
    if (n == null || n.isRead) return;
    n.isRead = true;
    notifyListeners();
  }

  void _pushNotification({
    required String title,
    required String body,
    required NotificationType type,
    String? bubbleId,
    String? userId,
  }) {
    notifications.insert(
      0,
      AppNotification(
        id: 'n_${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        body: body,
        createdAt: DateTime.now(),
        type: type,
        bubbleId: bubbleId,
        userId: userId,
      ),
    );
  }

  ItineraryPlan buildItinerary(String query) {
    lastItineraryQuery = query;
    _lastPlan = ItineraryService.generate(
      query: query,
      mode: user?.appMode ?? AppMode.adult,
      bubbles: openBubbles,
      nearPlaces: nearYou,
    );
    notifyListeners();
    return _lastPlan!;
  }

  BubblePlan? bubbleById(String id) {
    try {
      return [
        ...createdBubbles,
        ...MockData.bubbles(mode: user?.appMode ?? AppMode.adult),
      ].firstWhere((b) => b.id == id);
    } catch (_) {
      return null;
    }
  }
}

extension _FirstOrNull<E> on Iterable<E> {
  E? get firstOrNull {
    final it = iterator;
    if (!it.moveNext()) return null;
    return it.current;
  }
}
