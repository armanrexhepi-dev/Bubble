import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/bubble_plan.dart';
import '../theme/app_theme.dart';
import 'verified_badge.dart';

class BubbleCard extends StatelessWidget {
  const BubbleCard({super.key, required this.bubble, required this.onTap});

  final BubblePlan bubble;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final time = DateFormat('EEE, HH:mm').format(bubble.startTime);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border(left: BorderSide(color: bubble.category.color, width: 4)),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: bubble.category.color.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(10)),
                    child: Icon(bubble.category.icon, color: bubble.category.color, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(bubble.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15))),
                  if (bubble.hostVerified) const VerifiedBadge(compact: true),
                ],
              ),
              const SizedBox(height: 8),
              Text(bubble.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
              const SizedBox(height: 10),
              Row(children: [const Icon(Icons.place_outlined, size: 14), const SizedBox(width: 4), Expanded(child: Text(bubble.locationName, style: const TextStyle(fontSize: 12))), Text('$time · ${bubble.spotsLeft} spots')]),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppTheme.safe.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
                child: Text(bubble.safetyFromReviews, style: const TextStyle(fontSize: 11, color: AppTheme.safe, fontWeight: FontWeight.w500)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
