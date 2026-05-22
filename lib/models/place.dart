import 'enums.dart';
import 'social_models.dart';

class Place {
  Place({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.address,
    required this.lat,
    required this.lng,
    required this.priceRange,
    required this.isVerifiedBusiness,
    required this.imageUrl,
    this.vibes = const [],
    this.isOpenNow = true,
    this.rating = 4.5,
    this.distanceKm,
    this.walkMinutes,
    this.driveMinutes,
    this.hasLiveEvent = false,
    this.eventTitle,
    this.isAdultOnly = false,
    this.reviews = const [],
    this.menu = const [],
  });

  final String id;
  final String name;
  final String description;
  final BubbleCategory category;
  final String address;
  final double lat;
  final double lng;
  final String priceRange;
  final bool isVerifiedBusiness;
  final String imageUrl;
  final List<VibeTag> vibes;
  final bool isOpenNow;
  final double rating;
  double? distanceKm;
  int? walkMinutes;
  int? driveMinutes;
  final bool hasLiveEvent;
  final String? eventTitle;
  final bool isAdultOnly;
  final List<PlaceReview> reviews;
  final List<MenuItem> menu;
}

class BusinessProfile {
  BusinessProfile({
    required this.id,
    required this.name,
    required this.type,
    required this.description,
    required this.address,
    required this.lat,
    required this.lng,
    required this.openHours,
    required this.priceRange,
    required this.isVerified,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    this.vibes = const [],
    this.services = const [],
    this.promotions = const [],
    this.liveStatus,
    this.reviews = const [],
    this.menu = const [],
  });

  final String id;
  final String name;
  final String type;
  final String description;
  final String address;
  final double lat;
  final double lng;
  final String openHours;
  final String priceRange;
  final bool isVerified;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final List<VibeTag> vibes;
  final List<String> services;
  final List<String> promotions;
  final String? liveStatus;
  final List<PlaceReview> reviews;
  final List<MenuItem> menu;
}

class ItineraryStop {
  ItineraryStop({
    required this.order,
    required this.title,
    required this.subtitle,
    required this.placeName,
    required this.lat,
    required this.lng,
    required this.durationMinutes,
    this.costEur,
    this.safetyNote,
  });

  final int order;
  final String title;
  final String subtitle;
  final String placeName;
  final double lat;
  final double lng;
  final int durationMinutes;
  final double? costEur;
  final String? safetyNote;
}

class ItineraryPlan {
  ItineraryPlan({
    required this.title,
    required this.summary,
    required this.stops,
    required this.totalCostEur,
    required this.totalWalkMinutes,
    required this.safetyNotes,
    required this.suggestedBubbleIds,
  });

  final String title;
  final String summary;
  final List<ItineraryStop> stops;
  final double totalCostEur;
  final int totalWalkMinutes;
  final List<String> safetyNotes;
  final List<String> suggestedBubbleIds;
}

class ChatMessage {
  ChatMessage({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.text,
    required this.sentAt,
    this.isSystem = false,
  });

  final String id;
  final String senderId;
  final String senderName;
  final String text;
  final DateTime sentAt;
  final bool isSystem;
}
