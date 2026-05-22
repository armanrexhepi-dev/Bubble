import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../core/mobile_layout.dart';
import '../../models/enums.dart';
import '../../models/onboarding_data.dart';
import '../../models/user_profile.dart';
import '../../theme/app_theme.dart';
import '../main/main_shell.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen(
      {super.key, required this.data, required this.appMode});

  final OnboardingData data;
  final AppMode appMode;

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();

  bool _phoneVerified = false;
  bool _emailVerified = false;
  bool _isSubmitting = false;

  bool get _canComplete => _phoneVerified || _emailVerified;

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _verifyContact({required bool isPhone}) async {
    final value =
        isPhone ? _phoneController.text.trim() : _emailController.text.trim();

    if (isPhone) {
      if (value.length < 8) {
        _showMessage('Enter a valid phone number (at least 8 digits)');
        return;
      }
    } else {
      if (!value.contains('@') || !value.contains('.')) {
        _showMessage('Enter a valid email address');
        return;
      }
    }

    final code = await _showCodeDialog(isPhone ? 'phone' : 'email');
    if (code == null) return;

    if (code != '123456') {
      _showMessage('Wrong code. Use 123456 for this demo.');
      return;
    }

    setState(() {
      if (isPhone) {
        _phoneVerified = true;
      } else {
        _emailVerified = true;
      }
    });
    _showMessage(isPhone ? 'Phone verified!' : 'Email verified!',
        success: true);
  }

  Future<String?> _showCodeDialog(String type) {
    final codeController = TextEditingController();
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text('Verify your $type'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Demo code:',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const Text('123456',
                style: TextStyle(
                    fontSize: 22,
                    color: AppTheme.primary,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            TextField(
              controller: codeController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration:
                  const InputDecoration(labelText: 'Enter 6-digit code'),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, codeController.text.trim()),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _showMessage(String text, {bool success = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        backgroundColor: success ? AppTheme.safe : null,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _completeVerification() async {
    if (!_canComplete) {
      _showMessage('Verify your phone number or email first');
      return;
    }

    setState(() => _isSubmitting = true);

    final d = widget.data;
    final profile = UserProfile(
      id: 'me',
      firstName: d.firstName,
      surname: d.surname,
      age: d.age,
      role: d.role,
      interests: d.interests,
      otherInterest: d.otherInterest,
      appMode: widget.appMode,
      avatarUrl: d.avatarUrl,
      bio: d.bio,
      languages: d.languages,
      phone: _phoneVerified ? _phoneController.text.trim() : null,
      email: _emailVerified ? _emailController.text.trim() : null,
      phoneVerified: _phoneVerified,
      emailVerified: _emailVerified,
      verification: VerificationStatus.verified,
      isTouristMode: d.role == UserRole.tourist,
      trustScore: 72,
      badges: [
        if (d.role == UserRole.student) TrustBadge.studentVerified,
        if (d.role == UserRole.tourist) TrustBadge.verifiedTourist,
      ],
    );

    appState.setUser(profile);

    if (!mounted) return;

    await Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainShell()),
      (route) => false,
    );
  }

  void _skip() {
    final d = widget.data;
    final profile = UserProfile(
      id: 'me',
      firstName: d.firstName,
      surname: d.surname,
      age: d.age,
      role: d.role,
      interests: d.interests,
      otherInterest: d.otherInterest,
      appMode: widget.appMode,
      avatarUrl: d.avatarUrl,
      bio: d.bio,
      languages: d.languages,
      verification: VerificationStatus.none,
      isTouristMode: d.role == UserRole.tourist,
      trustScore: 35,
    );
    appState.setUser(profile);
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainShell()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trust & safety')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: MobileLayout.pagePadding(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.shield_rounded, color: AppTheme.primary),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Verify your phone or email to continue. At least one is required.',
                        style: TextStyle(fontSize: 13, height: 1.35),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _ContactCard(
                title: 'Phone number',
                icon: Icons.phone_android_rounded,
                controller: _phoneController,
                verified: _phoneVerified,
                enabled: !_phoneVerified,
                keyboard: TextInputType.phone,
                hint: '+383 44 123 456',
                onVerify: () => _verifyContact(isPhone: true),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey.shade400)),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text('OR',
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textSecondary)),
                  ),
                  Expanded(child: Divider(color: Colors.grey.shade400)),
                ],
              ),
              const SizedBox(height: 14),
              _ContactCard(
                title: 'Email',
                icon: Icons.email_outlined,
                controller: _emailController,
                verified: _emailVerified,
                enabled: !_emailVerified,
                keyboard: TextInputType.emailAddress,
                hint: 'you@email.com',
                onVerify: () => _verifyContact(isPhone: false),
              ),
              if (_canComplete) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.check_circle,
                        color: AppTheme.safe, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      _phoneVerified && _emailVerified
                          ? 'Phone & email verified'
                          : _phoneVerified
                              ? 'Phone verified'
                              : 'Email verified',
                      style: const TextStyle(
                          color: AppTheme.safe, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isSubmitting || !_canComplete
                    ? null
                    : _completeVerification,
                child: _isSubmitting
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : const Text('Complete verification'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: _isSubmitting ? null : _skip,
                child: const Text('Skip for now — browse only'),
              ),
              const SizedBox(height: 12),
              const Text(
                'Optional later: ID check & selfie for extra trust badges.',
                style: TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.title,
    required this.icon,
    required this.controller,
    required this.verified,
    required this.enabled,
    required this.keyboard,
    required this.hint,
    required this.onVerify,
  });

  final String title;
  final IconData icon;
  final TextEditingController controller;
  final bool verified;
  final bool enabled;
  final TextInputType keyboard;
  final String hint;
  final VoidCallback onVerify;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: verified ? AppTheme.safe : AppTheme.primary),
                const SizedBox(width: 8),
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                const Spacer(),
                if (verified)
                  const Row(
                    children: [
                      Icon(Icons.verified_rounded,
                          color: AppTheme.safe, size: 18),
                      SizedBox(width: 4),
                      Text('Verified',
                          style: TextStyle(
                              color: AppTheme.safe,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: controller,
              enabled: enabled,
              keyboardType: keyboard,
              decoration: InputDecoration(hintText: hint, isDense: true),
            ),
            if (!verified) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonal(
                  onPressed: onVerify,
                  child: const Text('Send verification code'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
