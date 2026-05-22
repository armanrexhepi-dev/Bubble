import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../models/enums.dart';
import '../../theme/app_theme.dart';
import '../../widgets/vibe_chip.dart';

class CreateBubbleScreen extends StatefulWidget {
  const CreateBubbleScreen({super.key});

  @override
  State<CreateBubbleScreen> createState() => _CreateBubbleScreenState();
}

class _CreateBubbleScreenState extends State<CreateBubbleScreen> {
  final _title = TextEditingController();
  final _desc = TextEditingController();
  final _location = TextEditingController(text: 'Public venue — Prishtina center');
  BubbleCategory _category = BubbleCategory.food;
  int _max = 4;

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    _location.dispose();
    super.dispose();
  }

  void _submit() {
    final user = appState.user;
    if (user == null) return;
    if (!user.canCreatePublicBubble) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Verify your account or get vouched/reviewed to create public Bubbles.')),
      );
      return;
    }
    if (_title.text.trim().isEmpty) return;
    appState.publishBubble(
      title: _title.text.trim(),
      description: _desc.text.trim().isEmpty
          ? 'Public meetup posted from Bubble.'
          : _desc.text.trim(),
      locationName: _location.text.trim().isEmpty
          ? 'Public venue near me'
          : _location.text.trim(),
      category: _category,
      maxParticipants: _max,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Bubble published! Safety is shown from your profile reviews.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final user = appState.user;
    final canCreate = user?.canCreatePublicBubble ?? false;
    final safetyNote = user != null
        ? (user.reviewCount > 0 ? 'Your safety score: ${user.safetyScore.toStringAsFixed(1)}★ (${user.reviewCount} reviews)' : user.vouches.isNotEmpty ? 'Vouched — building trust' : 'No reviews yet — guests see "new host"')
        : '';

    return Scaffold(
      appBar: AppBar(title: const Text('Create a Bubble')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!canCreate)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppTheme.warning.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                  child: const Text('Verify + reviews or a vouch required. Public locations only.'),
                ),
              if (safetyNote.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(safetyNote, style: const TextStyle(fontSize: 13, color: AppTheme.safe, fontWeight: FontWeight.w500)),
                ),
              const SizedBox(height: 16),
              TextField(controller: _title, decoration: const InputDecoration(labelText: 'Title')),
              const SizedBox(height: 12),
              TextField(controller: _desc, decoration: const InputDecoration(labelText: 'Description'), maxLines: 3),
              const SizedBox(height: 12),
              TextField(controller: _location, decoration: const InputDecoration(labelText: 'Public meetup location', helperText: 'No private homes')),
              const SizedBox(height: 16),
              const Text('Category', style: TextStyle(fontWeight: FontWeight.w600)),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: BubbleCategory.values
                    .where((c) => user?.isStudentMode != true || c != BubbleCategory.nightlife)
                    .map((c) => CategoryChip(category: c, selected: _category == c, onTap: () => setState(() => _category = c)))
                    .toList(),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Text('Max participants'),
                  Expanded(child: Slider(value: _max.toDouble(), min: 2, max: 10, divisions: 8, onChanged: (v) => setState(() => _max = v.round()))),
                  Text('$_max'),
                ],
              ),
              const SizedBox(height: 24),
              ElevatedButton(onPressed: canCreate ? _submit : null, child: const Text('Publish Bubble')),
            ],
          ),
        ),
      ),
    );
  }
}
