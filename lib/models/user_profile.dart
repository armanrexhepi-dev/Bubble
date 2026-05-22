import 'enums.dart';
import 'social_models.dart';

class UserProfile {
  UserProfile({
    required this.id,
    required this.firstName,
    required this.surname,
    required this.age,
    required this.role,
    required List<BubbleCategory> interests,
    required this.appMode,
    required this.avatarUrl,
    this.otherInterest,
    this.bio = '',
    List<String> languages = const ['English'],
    this.verification = VerificationStatus.none,
    this.trustScore = 50,
    this.completedMeetups = 0,
    this.hostRating = 0,
    this.guestRating = 0,
    this.noShowRate = 0,
    this.reportCount = 0,
    List<TrustBadge> badges = const [],
    this.isTouristMode = false,
    this.stayDays,
    this.budget,
    this.wantsEnglishFriendly = false,
    List<String> friendIds = const [],
    List<ProfileReview> safetyReviews = const [],
    List<Vouch> vouches = const [],
    this.phone,
    this.email,
    this.phoneVerified = false,
    this.emailVerified = false,
  })  : interests = List.of(interests),
        languages = List.of(languages),
        badges = List.of(badges),
        friendIds = List.of(friendIds),
        safetyReviews = List.of(safetyReviews),
        vouches = List.of(vouches);

  final String id;
  final String firstName;
  final String surname;
  final int age;
  final UserRole role;
  final List<BubbleCategory> interests;
  final String? otherInterest;
  final AppMode appMode;
  final String avatarUrl;
  String bio;
  List<String> languages;
  VerificationStatus verification;
  int trustScore;
  int completedMeetups;
  double hostRating;
  double guestRating;
  double noShowRate;
  int reportCount;
  List<TrustBadge> badges;
  bool isTouristMode;
  int? stayDays;
  String? budget;
  bool wantsEnglishFriendly;
  List<String> friendIds;
  List<ProfileReview> safetyReviews;
  List<Vouch> vouches;
  String? phone;
  String? email;
  bool phoneVerified;
  bool emailVerified;

  String get displayName => '$firstName $surname';
  bool get hasContactVerification => phoneVerified || emailVerified;
  bool get isVerified => verification == VerificationStatus.verified;
  int get friendCount => friendIds.length;
  int get reviewCount => safetyReviews.length;

  double get safetyScore {
    if (safetyReviews.isEmpty) return 0;
    return safetyReviews.map((r) => r.safetyRating).reduce((a, b) => a + b) /
        safetyReviews.length;
  }

  String get safetyLabel {
    final s = safetyScore;
    if (reviewCount == 0) return 'No reviews yet';
    if (s >= 4.5) return 'Very safe to meet';
    if (s >= 3.5) return 'Generally safe';
    if (s >= 2.5) return 'Mixed reviews';
    return 'Use caution';
  }

  bool get canVouchOthers =>
      isVerified && trustScore >= 75 && reviewCount >= 3 && safetyScore >= 4.0;

  bool get canCreatePublicBubble =>
      isVerified && hasContactVerification && trustScore >= 40;

  bool get isStudentMode => appMode == AppMode.student;

  BubbleCategory? get primaryInterest =>
      interests.isNotEmpty ? interests.first : null;
}
