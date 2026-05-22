import 'package:flutter/material.dart';

enum AppMode { adult, student }

enum UserRole { local, tourist, student }

enum VerificationStatus { none, pending, verified }

enum BubbleCategory {
  food('Food', Icons.restaurant_rounded, Color(0xFFFF6B6B)),
  culture('Culture', Icons.museum_rounded, Color(0xFF8B5CF6)),
  nightlife('Nightlife', Icons.nightlife_rounded, Color(0xFF5B4AE8)),
  nature('Nature', Icons.park_rounded, Color(0xFF22C55E)),
  music('Live music', Icons.music_note_rounded, Color(0xFFEC4899)),
  sports('Sports', Icons.sports_soccer_rounded, Color(0xFF0EA5E9)),
  workshop('Workshop', Icons.school_rounded, Color(0xFFF59E0B)),
  hidden('Hidden gem', Icons.explore_rounded, Color(0xFF14B8A6)),
  other('Other', Icons.more_horiz_rounded, Color(0xFF64748B));

  const BubbleCategory(this.label, this.icon, this.color);
  final String label;
  final IconData icon;
  final Color color;
}

enum MoodType {
  bored('I\'m bored'),
  meetPeople('Meet people'),
  food('Want food'),
  culture('Want culture'),
  nature('Want nature'),
  nightlife('Want nightlife'),
  safeCalm('Safe & calm'),
  surprise('Surprise me');

  const MoodType(this.label);
  final String label;
}

enum SafetyLevel { low, medium, high }

enum VibeTag {
  chill('Chill'),
  loud('Loud'),
  romantic('Romantic'),
  artsy('Artsy'),
  traditional('Traditional'),
  fancy('Fancy'),
  budget('Budget-friendly'),
  studentFriendly('Student-friendly'),
  touristFriendly('Tourist-friendly'),
  soloFriendly('Solo-friendly'),
  groupFriendly('Group-friendly'),
  womenFriendly('Women-friendly'),
  familyFriendly('Family-friendly'),
  openNow('Open now'),
  freeEntry('Free entry'),
  liveMusic('Live music'),
  hiddenGem('Hidden gem');

  const VibeTag(this.label);
  final String label;
}

enum TrustBadge {
  safeHost('Safe Host'),
  greatPlanner('Great Planner'),
  localGuide('Local Guide'),
  verifiedTourist('Verified Tourist'),
  studentVerified('Student Verified'),
  businessVerified('Business Verified');

  const TrustBadge(this.label);
  final String label;
}
