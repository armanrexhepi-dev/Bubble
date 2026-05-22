import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/social_models.dart';
import '../theme/app_theme.dart';
import 'profile_avatar.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.post,
    required this.onLike,
    required this.onAuthorTap,
    this.onBubbleTap,
  });

  final SocialPost post;
  final VoidCallback onLike;
  final VoidCallback onAuthorTap;
  final VoidCallback? onBubbleTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: onAuthorTap,
              child: Row(
                children: [
                  ProfileAvatar(url: post.authorAvatarUrl, radius: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(post.authorName,
                            style:
                                const TextStyle(fontWeight: FontWeight.w600)),
                        Text(DateFormat.MMMd().add_Hm().format(post.createdAt),
                            style: const TextStyle(
                                fontSize: 11, color: AppTheme.textSecondary)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(post.text),
            if (post.imageUrl != null) ...[
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(post.imageUrl!,
                    height: 160, width: double.infinity, fit: BoxFit.cover),
              ),
            ],
            if (post.linkedBubbleId != null && onBubbleTap != null) ...[
              const SizedBox(height: 8),
              ActionChip(
                avatar: const Icon(Icons.bubble_chart,
                    size: 16, color: AppTheme.primary),
                label: const Text('View Bubble'),
                onPressed: onBubbleTap,
              ),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton(
                  icon: Icon(
                      post.likedByMe
                          ? Icons.favorite_rounded
                          : Icons.favorite_border,
                      color: AppTheme.coral),
                  onPressed: onLike,
                ),
                Text('${post.likes}',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
