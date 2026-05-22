import 'enums.dart';

class BubblePlan {
  BubblePlan({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.locationName,
    required this.lat,
    required this.lng,
    required this.startTime,
    required this.hostId,
    required this.hostName,
    required this.hostTrustScore,
    required this.hostVerified,
    required this.maxParticipants,
    required this.currentParticipants,
    required this.minAge,
    required this.maxAge,
    required this.requiresVerification,
    this.hostSafetyScore = 0,
    this.hostReviewCount = 0,
    required this.isPublicPlace,
    this.vibes = const [],
    this.estimatedCostEur,
    this.appMode = AppMode.adult,
    this.isOfficial = false,
  });

  final String id;
  final String title;
  final String description;
  final BubbleCategory category;
  final String locationName;
  final double lat;
  final double lng;
  final DateTime startTime;
  final String hostId;
  final String hostName;
  final int hostTrustScore;
  final bool hostVerified;
  final int maxParticipants;
  int currentParticipants;
  final int minAge;
  final int maxAge;
  final double hostSafetyScore;
  final int hostReviewCount;
  final bool requiresVerification;
  final bool isPublicPlace;
  final List<VibeTag> vibes;
  final double? estimatedCostEur;
  final AppMode appMode;
  final bool isOfficial;

  int get spotsLeft => maxParticipants - currentParticipants;
  bool get isFull => spotsLeft <= 0;

  String get safetyFromReviews {
    if (hostReviewCount == 0) return 'New host — no reviews yet';
    if (hostSafetyScore >= 4.5) return 'Very safe (${hostSafetyScore.toStringAsFixed(1)}★)';
    if (hostSafetyScore >= 3.5) return 'Trusted (${hostSafetyScore.toStringAsFixed(1)}★)';
    if (hostSafetyScore >= 2.5) return 'Mixed (${hostSafetyScore.toStringAsFixed(1)}★)';
    return 'Low safety score';
  }
}

