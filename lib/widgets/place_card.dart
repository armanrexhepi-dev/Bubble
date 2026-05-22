import 'package:flutter/material.dart';

import '../models/place.dart';
import '../theme/app_theme.dart';
import 'place_image.dart';
import 'verified_badge.dart';

class PlaceCard extends StatelessWidget {
  const PlaceCard({super.key, required this.place, required this.onTap, this.onDirections});

  final Place place;
  final VoidCallback onTap;
  final VoidCallback? onDirections;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PlaceImage(url: place.imageUrl, height: 130),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text(place.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16))),
                            if (place.isVerifiedBusiness) const VerifiedBadge(compact: true, label: 'Biz'),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(place.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                        if (place.distanceKm != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('${place.distanceKm} km · ${place.walkMinutes} min walk', style: const TextStyle(fontSize: 11, color: AppTheme.primary, fontWeight: FontWeight.w500)),
                          ),
                        if (place.reviews.isNotEmpty)
                          Text('★ ${place.rating} · ${place.reviews.length} reviews', style: const TextStyle(fontSize: 11, color: AppTheme.warning)),
                      ],
                    ),
                  ),
                  if (onDirections != null)
                    IconButton(icon: const Icon(Icons.directions_rounded, color: AppTheme.accent), onPressed: onDirections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
