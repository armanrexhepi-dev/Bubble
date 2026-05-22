import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/mock_data.dart';
import '../../models/enums.dart';
import '../../models/onboarding_data.dart';
import '../../services/profile_photo_picker_stub.dart'
    if (dart.library.html) '../../services/profile_photo_picker_web.dart';
import '../../theme/app_theme.dart';
import '../../widgets/profile_avatar.dart';
import '../../widgets/vibe_chip.dart';
import 'age_mode_screen.dart';

class ProfileOnboardingScreen extends StatefulWidget {
  const ProfileOnboardingScreen({super.key});

  @override
  State<ProfileOnboardingScreen> createState() =>
      _ProfileOnboardingScreenState();
}

class _ProfileOnboardingScreenState extends State<ProfileOnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstName = TextEditingController();
  final _surname = TextEditingController();
  final _age = TextEditingController();
  final _bio = TextEditingController();
  final _otherInterest = TextEditingController();
  final Set<BubbleCategory> _interests = {};
  final Set<String> _languages = {'English'};
  UserRole _role = UserRole.local;
  String? _avatarUrl;

  @override
  void dispose() {
    _firstName.dispose();
    _surname.dispose();
    _age.dispose();
    _bio.dispose();
    _otherInterest.dispose();
    super.dispose();
  }

  void _toggleInterest(BubbleCategory c) {
    setState(() {
      if (_interests.contains(c)) {
        _interests.remove(c);
      } else {
        _interests.add(c);
      }
    });
  }

  Future<void> _pickFromGallery() async {
    final photo = await pickProfilePhoto();
    if (!mounted || photo == null) return;
    setState(() => _avatarUrl = photo);
  }

  void _continue() {
    if (!_formKey.currentState!.validate()) return;
    if (_avatarUrl == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please choose a profile photo'),
            behavior: SnackBarBehavior.floating),
      );
      return;
    }
    if (_interests.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Pick at least one interest'),
            behavior: SnackBarBehavior.floating),
      );
      return;
    }
    if (_interests.contains(BubbleCategory.other) &&
        _otherInterest.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Describe your other interest'),
            behavior: SnackBarBehavior.floating),
      );
      return;
    }

    final data = OnboardingData(
      firstName: _firstName.text.trim(),
      surname: _surname.text.trim(),
      age: int.parse(_age.text.trim()),
      role: _role,
      interests: _interests.toList(),
      otherInterest: _interests.contains(BubbleCategory.other)
          ? _otherInterest.text.trim()
          : null,
      avatarUrl: _avatarUrl!,
      bio: _bio.text.trim(),
      languages: _languages.toList(),
    );

    Navigator.push(
        context, MaterialPageRoute(builder: (_) => AgeModeScreen(data: data)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your profile')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Create your profile',
                    style:
                        TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Photo is required · pick multiple interests',
                    style: TextStyle(color: AppTheme.textSecondary)),
                const SizedBox(height: 20),
                Center(
                  child: Column(
                    children: [
                      ProfileAvatar(
                          url: _avatarUrl ?? '',
                          radius: 48,
                          showBorder: _avatarUrl != null),
                      const SizedBox(height: 10),
                      const Text('Choose profile photo *',
                          style: TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 13)),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: _pickFromGallery,
                        icon: const Icon(Icons.photo_library_outlined),
                        label: const Text('Choose from gallery'),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        alignment: WrapAlignment.center,
                        children: MockData.avatarPresets.map((url) {
                          final selected = _avatarUrl == url;
                          return GestureDetector(
                            onTap: () => setState(() => _avatarUrl = url),
                            child: CircleAvatar(
                              radius: 28,
                              backgroundColor: ProfileAvatar.presetColor(url),
                              child: selected
                                  ? const Icon(Icons.check, color: Colors.white)
                                  : null,
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                        child: TextFormField(
                            controller: _firstName,
                            decoration:
                                const InputDecoration(labelText: 'First name'),
                            validator: (v) =>
                                v == null || v.isEmpty ? 'Required' : null)),
                    const SizedBox(width: 12),
                    Expanded(
                        child: TextFormField(
                            controller: _surname,
                            decoration:
                                const InputDecoration(labelText: 'Surname'),
                            validator: (v) =>
                                v == null || v.isEmpty ? 'Required' : null)),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _age,
                  decoration: const InputDecoration(labelText: 'Age'),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (v) {
                    final n = int.tryParse(v ?? '');
                    if (n == null || n < 13 || n > 99) return 'Age 13–99';
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                    controller: _bio,
                    decoration: const InputDecoration(
                        labelText: 'Bio', hintText: 'A line about you…'),
                    maxLines: 2,
                    validator: (v) => v == null || v.trim().length < 5
                        ? 'Write a short bio (5+ chars)'
                        : null),
                const SizedBox(height: 16),
                const Text('Languages you know',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: MockData.languageOptions.map((lang) {
                    final on = _languages.contains(lang);
                    return FilterChip(
                      label: Text(lang),
                      selected: on,
                      onSelected: (v) => setState(() =>
                          v ? _languages.add(lang) : _languages.remove(lang)),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                const Text('I am a…',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                SegmentedButton<UserRole>(
                  segments: const [
                    ButtonSegment(value: UserRole.local, label: Text('Local')),
                    ButtonSegment(
                        value: UserRole.tourist, label: Text('Tourist')),
                    ButtonSegment(
                        value: UserRole.student, label: Text('Student')),
                  ],
                  selected: {_role},
                  onSelectionChanged: (s) => setState(() => _role = s.first),
                ),
                const SizedBox(height: 16),
                const Text('Interests (pick several)',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: BubbleCategory.values
                      .map((c) => CategoryChip(
                          category: c,
                          selected: _interests.contains(c),
                          onTap: () => _toggleInterest(c)))
                      .toList(),
                ),
                if (_interests.contains(BubbleCategory.other)) ...[
                  const SizedBox(height: 10),
                  TextField(
                      controller: _otherInterest,
                      decoration: const InputDecoration(
                          labelText: 'Other interest',
                          hintText: 'e.g. Photography walks')),
                ],
                const SizedBox(height: 28),
                ElevatedButton(
                    onPressed: _continue, child: const Text('Continue')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
