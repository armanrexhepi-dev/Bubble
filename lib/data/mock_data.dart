import '../models/bubble_plan.dart';
import '../models/enums.dart';
import '../models/place.dart';
import '../models/social_models.dart';
import '../models/user_profile.dart';

const double prishtinaLat = 42.6629;
const double prishtinaLng = 21.1655;
const double prizrenLat = 42.2139;
const double prizrenLng = 20.7397;

class MockData {
  static const avatarPresets = [
    'avatar:violet',
    'avatar:teal',
    'avatar:coral',
    'avatar:amber',
    'avatar:green',
    'avatar:plum',
  ];

  static const languageOptions = [
    'Albanian',
    'English',
    'Serbian',
    'German',
    'Turkish',
    'French',
  ];

  static List<UserProfile> allUsers = _buildUsers();

  static void resetUsers() => allUsers = _buildUsers();

  static List<UserProfile> _buildUsers() => [
        UserProfile(
          id: 'u2',
          firstName: 'Arben',
          surname: 'Krasniqi',
          age: 26,
          role: UserRole.local,
          interests: [BubbleCategory.food, BubbleCategory.culture],
          appMode: AppMode.adult,
          avatarUrl: avatarPresets[0],
          bio: 'Prishtina local · always down for coffee & culture.',
          languages: ['Albanian', 'English'],
          verification: VerificationStatus.verified,
          phoneVerified: true,
          phone: '+38344123456',
          trustScore: 88,
          completedMeetups: 24,
          hostRating: 4.8,
          friendIds: ['u3', 'u4', 'me'],
          safetyReviews: [
            ProfileReview(
                id: 'r1',
                reviewerId: 'u3',
                reviewerName: 'Elira M.',
                targetUserId: 'u2',
                safetyRating: 5,
                comment: 'Super safe host!',
                createdAt: DateTime.now().subtract(const Duration(days: 3))),
            ProfileReview(
                id: 'r2',
                reviewerId: 'u4',
                reviewerName: 'Driton L.',
                targetUserId: 'u2',
                safetyRating: 4.5,
                comment: 'Great communicator.',
                createdAt: DateTime.now().subtract(const Duration(days: 10))),
          ],
        ),
        UserProfile(
          id: 'u3',
          firstName: 'Elira',
          surname: 'Morina',
          age: 24,
          role: UserRole.local,
          interests: [BubbleCategory.music, BubbleCategory.nightlife],
          appMode: AppMode.adult,
          avatarUrl: avatarPresets[1],
          bio: 'Live music lover · weekend planner.',
          languages: ['Albanian', 'English', 'German'],
          verification: VerificationStatus.verified,
          emailVerified: true,
          email: 'elira@example.com',
          trustScore: 91,
          completedMeetups: 31,
          hostRating: 4.9,
          friendIds: ['u2', 'u5'],
          safetyReviews: [
            ProfileReview(
                id: 'r3',
                reviewerId: 'u2',
                reviewerName: 'Arben K.',
                targetUserId: 'u3',
                safetyRating: 5,
                comment: 'Felt very safe.',
                createdAt: DateTime.now().subtract(const Duration(days: 1))),
          ],
        ),
        UserProfile(
          id: 'u4',
          firstName: 'Driton',
          surname: 'Leka',
          age: 29,
          role: UserRole.tourist,
          interests: [BubbleCategory.food, BubbleCategory.hidden],
          appMode: AppMode.adult,
          avatarUrl: avatarPresets[2],
          bio: 'Showing tourists the best food in Kosovo.',
          languages: ['Albanian', 'English', 'German'],
          verification: VerificationStatus.verified,
          emailVerified: true,
          email: 'driton@example.com',
          trustScore: 85,
          friendIds: ['u2'],
          safetyReviews: [
            ProfileReview(
                id: 'r4',
                reviewerId: 'u2',
                reviewerName: 'Arben K.',
                targetUserId: 'u4',
                safetyRating: 4.8,
                comment: 'Amazing local guide.',
                createdAt: DateTime.now().subtract(const Duration(days: 5))),
          ],
        ),
        UserProfile(
          id: 'u5',
          firstName: 'Arta',
          surname: 'Berisha',
          age: 22,
          role: UserRole.local,
          interests: [BubbleCategory.nature, BubbleCategory.sports],
          appMode: AppMode.adult,
          avatarUrl: avatarPresets[3],
          bio: 'Hiking & outdoor Bubbles every weekend.',
          languages: ['Albanian', 'English'],
          verification: VerificationStatus.verified,
          phoneVerified: true,
          trustScore: 95,
          completedMeetups: 18,
          friendIds: ['u3'],
          safetyReviews: [
            ProfileReview(
                id: 'r5',
                reviewerId: 'u3',
                reviewerName: 'Elira M.',
                targetUserId: 'u5',
                safetyRating: 5,
                comment: 'Best hike organizer.',
                createdAt: DateTime.now().subtract(const Duration(days: 2))),
          ],
        ),
        UserProfile(
          id: 'u6',
          firstName: 'Blerta',
          surname: 'Shala',
          age: 16,
          role: UserRole.student,
          interests: [BubbleCategory.workshop, BubbleCategory.culture],
          appMode: AppMode.student,
          avatarUrl: avatarPresets[4],
          bio: 'Student events only · public places.',
          languages: ['Albanian', 'English'],
          verification: VerificationStatus.verified,
          emailVerified: true,
          trustScore: 76,
          friendIds: [],
          safetyReviews: [],
          vouches: [],
        ),
        UserProfile(
          id: 'u7',
          firstName: 'Leon',
          surname: 'Hoxha',
          age: 20,
          role: UserRole.local,
          interests: [BubbleCategory.other],
          otherInterest: 'Photography walks',
          appMode: AppMode.adult,
          avatarUrl: avatarPresets[5],
          bio: 'New to hosting — vouched by trusted locals.',
          languages: ['Albanian', 'English'],
          verification: VerificationStatus.verified,
          phoneVerified: true,
          trustScore: 45,
          friendIds: [],
          safetyReviews: [],
          vouches: [
            Vouch(
                id: 'v1',
                voucherId: 'u2',
                voucherName: 'Arben K.',
                targetUserId: 'u7',
                message: 'Met Leon twice — reliable & friendly.',
                createdAt: DateTime.now().subtract(const Duration(days: 1))),
          ],
        ),
      ];

  static List<SocialPost> posts() {
    final now = DateTime.now();
    return [
      SocialPost(
          id: 'post1',
          authorId: 'u2',
          authorName: 'Arben K.',
          authorAvatarUrl: avatarPresets[0],
          text: 'Who\'s up for coffee near the center tonight? ☕',
          createdAt: now.subtract(const Duration(hours: 1)),
          linkedBubbleId: 'b1',
          likes: 12),
      SocialPost(
          id: 'post2',
          authorId: 'u3',
          authorName: 'Elira M.',
          authorAvatarUrl: avatarPresets[1],
          text: 'Live band at Zone Club was incredible last night 🎸',
          createdAt: now.subtract(const Duration(hours: 5)),
          imageUrl:
              'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400',
          likes: 28),
      SocialPost(
          id: 'post3',
          authorId: 'u5',
          authorName: 'Arta B.',
          authorAvatarUrl: avatarPresets[3],
          text: 'Germia hike this weekend — DM or join my Bubble!',
          createdAt: now.subtract(const Duration(hours: 8)),
          linkedBubbleId: 'b4',
          likes: 19),
      SocialPost(
          id: 'post4',
          authorId: 'u4',
          authorName: 'Driton L.',
          authorAvatarUrl: avatarPresets[2],
          text: 'Best flija in Prishtina is at Hani i vjetër. Fight me.',
          createdAt: now.subtract(const Duration(days: 1)),
          likes: 45),
    ];
  }

  static List<Place> places({AppMode mode = AppMode.adult}) {
    final all = [
      _place(
          'p1',
          'Hani i vjetër',
          'Traditional Kosovo food in a cozy setting.',
          BubbleCategory.food,
          42.6638,
          21.1602,
          'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=600',
          4.8,
          menu: [
            MenuItem(name: 'Flija', price: '€6'),
            MenuItem(name: 'Tavë kosi', price: '€8'),
            MenuItem(name: 'Mixed grill', price: '€12')
          ],
          reviews: [
            _pr('Great traditional food!', 5, 'Sarah'),
            _pr('Busy on weekends', 4, 'Mark')
          ]),
      _place(
          'p2',
          'Soma Book Station',
          'Artsy café — great for first meetups.',
          BubbleCategory.culture,
          42.6612,
          21.1588,
          'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=600',
          4.7,
          menu: [
            MenuItem(name: 'Espresso', price: '€1.5'),
            MenuItem(name: 'Cappuccino', price: '€2'),
            MenuItem(name: 'Cake slice', price: '€3')
          ]),
      _place(
          'p3',
          'Zone Club',
          'Live music and nightlife — 18+.',
          BubbleCategory.nightlife,
          42.6655,
          21.1720,
          'https://images.unsplash.com/photo-1571266028247-e4733b0bfbb6?w=600',
          4.4,
          isAdultOnly: true,
          hasLiveEvent: true,
          eventTitle: 'Live band 22:00'),
      _place(
          'p4',
          'Germia Park',
          'Nature walks and hiking.',
          BubbleCategory.nature,
          42.6880,
          21.1850,
          'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=600',
          4.9,
          price: 'Free'),
      _place(
          'p5',
          'National Library',
          'Iconic architecture & exhibitions.',
          BubbleCategory.culture,
          42.6560,
          21.1640,
          'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=600',
          4.6),
      _place(
          'p6',
          'Student Hub Café',
          'Student workshops — no alcohol.',
          BubbleCategory.workshop,
          42.6590,
          21.1520,
          'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=600',
          4.5),
      _place(
          'pz1',
          'Shadervan Square',
          'Central public square for safe meetups in Prizren.',
          BubbleCategory.culture,
          42.2096,
          20.7418,
          'https://images.unsplash.com/photo-1513836279014-a89f7a76ae86?w=600',
          4.8,
          price: 'Free',
          address: 'Prizren, Kosovo'),
      _place(
          'pz2',
          'Lumbardhi Riverside',
          'Walkable riverside cafes and public meetup spots.',
          BubbleCategory.food,
          42.2108,
          20.7399,
          'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=600',
          4.7,
          address: 'Prizren, Kosovo'),
      _place(
          'pz3',
          'Prizren Fortress Trail',
          'Scenic public walk above the city.',
          BubbleCategory.nature,
          42.2080,
          20.7467,
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=600',
          4.9,
          price: 'Free',
          address: 'Prizren, Kosovo'),
    ];
    if (mode == AppMode.student) {
      return all
          .where(
              (p) => !p.isAdultOnly && p.category != BubbleCategory.nightlife)
          .toList();
    }
    return all;
  }

  static Place _place(String id, String name, String desc, BubbleCategory cat,
      double lat, double lng, String img, double rating,
      {String price = '€€',
      String? address,
      bool isAdultOnly = false,
      bool hasLiveEvent = false,
      String? eventTitle,
      List<MenuItem>? menu,
      List<PlaceReview>? reviews}) {
    return Place(
      id: id,
      name: name,
      description: desc,
      category: cat,
      address: 'Prishtinë, Kosovo',
      lat: lat,
      lng: lng,
      priceRange: price,
      isVerifiedBusiness: true,
      imageUrl: img,
      rating: rating,
      isAdultOnly: isAdultOnly,
      hasLiveEvent: hasLiveEvent,
      eventTitle: eventTitle,
      menu: menu ?? [],
      reviews: reviews ?? [],
      vibes: [VibeTag.touristFriendly, VibeTag.chill],
    );
  }

  static PlaceReview _pr(String c, double r, String author) => PlaceReview(
      id: author,
      authorName: author,
      rating: r,
      comment: c,
      createdAt: DateTime.now().subtract(const Duration(days: 7)));

  static List<BubblePlan> bubbles({AppMode mode = AppMode.adult}) {
    final now = DateTime.now();
    final u2 = allUsers.firstWhere((u) => u.id == 'u2');
    final u3 = allUsers.firstWhere((u) => u.id == 'u3');
    final u4 = allUsers.firstWhere((u) => u.id == 'u4');
    final u5 = allUsers.firstWhere((u) => u.id == 'u5');
    final u7 = allUsers.firstWhere((u) => u.id == 'u7');

    final all = [
      _bubble(
          'b1',
          'Coffee near Prishtina center?',
          'Relaxed coffee & chat. Public café only.',
          BubbleCategory.food,
          'Soma Book Station',
          42.6612,
          21.1588,
          now.add(const Duration(hours: 2)),
          u2),
      _bubble(
          'b2',
          'Live music tonight — 2 more can join',
          'Meet at entrance. Public venue.',
          BubbleCategory.music,
          'Zone Club',
          42.6655,
          21.1720,
          now.add(const Duration(hours: 6)),
          u3,
          requiresVerification: true),
      _bubble(
          'b3',
          'Tourists — traditional food tour',
          'English-friendly food tour.',
          BubbleCategory.food,
          'Hani i vjetër',
          42.6638,
          21.1602,
          now.add(const Duration(hours: 4)),
          u4),
      _bubble(
          'b4',
          'Weekend hiking — Germia',
          'Easy-moderate trail. Group meet at entrance.',
          BubbleCategory.nature,
          'Germia Park',
          42.6880,
          21.1850,
          now.add(const Duration(days: 2)),
          u5,
          maxP: 8,
          current: 5),
      _bubble(
          'b5',
          'Student study & board games',
          'Public student café only.',
          BubbleCategory.workshop,
          'Student Hub Café',
          42.6590,
          21.1520,
          now.add(const Duration(hours: 3)),
          allUsers.firstWhere((u) => u.id == 'u6'),
          appMode: AppMode.student,
          minAge: 14,
          maxAge: 17),
      _bubble(
          'b6',
          'Photo walk — new host',
          'Vouched host · city center walk.',
          BubbleCategory.other,
          'National Library',
          42.6560,
          21.1640,
          now.add(const Duration(hours: 5)),
          u7),
    ];
    return all
        .where((b) => mode == AppMode.student
            ? (b.appMode == AppMode.student || b.maxAge <= 17)
            : b.appMode != AppMode.student || b.minAge >= 18)
        .toList();
  }

  static BubblePlan _bubble(
      String id,
      String title,
      String desc,
      BubbleCategory cat,
      String loc,
      double lat,
      double lng,
      DateTime time,
      UserProfile host,
      {bool requiresVerification = false,
      AppMode appMode = AppMode.adult,
      int maxP = 4,
      int current = 2,
      int minAge = 18,
      int maxAge = 40}) {
    return BubblePlan(
      id: id,
      title: title,
      description: desc,
      category: cat,
      locationName: loc,
      lat: lat,
      lng: lng,
      startTime: time,
      hostId: host.id,
      hostName: '${host.firstName} ${host.surname[0]}.',
      hostTrustScore: host.trustScore,
      hostVerified: host.isVerified,
      hostSafetyScore: host.safetyScore,
      hostReviewCount: host.reviewCount,
      maxParticipants: maxP,
      currentParticipants: current,
      minAge: minAge,
      maxAge: maxAge,
      requiresVerification: requiresVerification,
      isPublicPlace: true,
      appMode: appMode,
    );
  }

  static BusinessProfile businessForPlace(String placeId) {
    final p = places()
        .firstWhere((x) => x.id == placeId, orElse: () => places().first);
    return BusinessProfile(
      id: 'biz_$placeId',
      name: p.name,
      type: 'Venue',
      description: p.description,
      address: p.address,
      lat: p.lat,
      lng: p.lng,
      openHours: '10:00 – 23:00',
      priceRange: p.priceRange,
      isVerified: p.isVerifiedBusiness,
      rating: p.rating,
      reviewCount: p.reviews.length + 12,
      imageUrl: p.imageUrl,
      reviews: p.reviews,
      menu: p.menu,
      liveStatus: 'Moderately busy',
    );
  }

  static List<String> assistantPrompts = [
    'I\'m a tourist in Prishtina and I want traditional food',
    'Something fun tonight under 20 euros',
    'I\'m alone and want to meet people safely',
    'Plan me a chill evening with food and music',
    'Suggest near me right now',
  ];

  static List<String> touristRoutes = [
    'One day in Prishtina',
    'Traditional food route',
    'Cultural route',
    'Nature route',
  ];

  static List<String> localShortcuts = [
    'Near me',
    'What\'s happening now?',
    'Tonight in Prishtina',
    'I\'m bored',
    'Hidden gems',
  ];
}
