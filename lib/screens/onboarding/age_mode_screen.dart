import 'package:flutter/material.dart';

import '../../models/enums.dart';
import '../../models/onboarding_data.dart';
import '../../theme/app_theme.dart';
import 'verification_screen.dart';

class AgeModeScreen extends StatelessWidget {
  const AgeModeScreen({super.key, required this.data});

  final OnboardingData data;

  @override
  Widget build(BuildContext context) {
    final isMinor = data.age < 18;

    return Scaffold(
      appBar: AppBar(title: const Text('Choose your Bubble')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Two separate modes', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Under-18 and 18+ never mix on social plans.', style: TextStyle(color: AppTheme.textSecondary)),
              const SizedBox(height: 24),
              if (isMinor)
                _ModeCard(title: 'Bubble Student', subtitle: 'No nightlife · stricter moderation', icon: Icons.school_rounded, color: AppTheme.accent, onTap: () => _go(context, AppMode.student))
              else ...[
                _ModeCard(title: 'Bubble 18+', subtitle: 'Full city & social exploration', icon: Icons.nightlife_rounded, color: AppTheme.primary, onTap: () => _go(context, AppMode.adult)),
                const SizedBox(height: 12),
                _ModeCard(title: 'Bubble Student (optional)', subtitle: 'Student-only events', icon: Icons.groups_rounded, color: AppTheme.accent, onTap: () => _go(context, AppMode.student)),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _go(BuildContext context, AppMode mode) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => VerificationScreen(data: data, appMode: mode)));
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({required this.title, required this.subtitle, required this.icon, required this.color, required this.onTap});
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withValues(alpha: 0.15), child: Icon(icon, color: color)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
