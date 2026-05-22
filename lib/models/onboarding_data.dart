import 'enums.dart';

class OnboardingData {
  OnboardingData({
    required this.firstName,
    required this.surname,
    required this.age,
    required this.role,
    required this.interests,
    required this.avatarUrl,
    required this.bio,
    required this.languages,
    this.otherInterest,
  });

  final String firstName;
  final String surname;
  final int age;
  final UserRole role;
  final List<BubbleCategory> interests;
  final String? otherInterest;
  final String avatarUrl;
  final String bio;
  final List<String> languages;
}
