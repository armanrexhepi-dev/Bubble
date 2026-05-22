import 'package:flutter/material.dart';

import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../utils/maps_launcher.dart';
import '../../widgets/place_image.dart';
import '../../widgets/verified_badge.dart';
import 'reservation_request_screen.dart';

class BusinessProfileScreen extends StatelessWidget {
  const BusinessProfileScreen({super.key, this.placeId});

  final String? placeId;

  @override
  Widget build(BuildContext context) {
    final biz = MockData.businessForPlace(placeId ?? 'p1');

    return Scaffold(
      appBar: AppBar(title: Text(biz.name)),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          PlaceImage(url: biz.imageUrl, height: 200),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(biz.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
                    if (biz.isVerified) const VerifiedBadge(label: 'Business'),
                  ],
                ),
                Text('${biz.type} · ${biz.priceRange} · ★ ${biz.rating}', style: const TextStyle(color: AppTheme.textSecondary)),
                if (biz.liveStatus != null) Chip(label: Text(biz.liveStatus!)),
                const SizedBox(height: 12),
                Text(biz.description),
                const SizedBox(height: 20),
                const Text('Menu', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ...biz.menu.map((m) => Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        title: Text(m.name, style: const TextStyle(fontWeight: FontWeight.w500)),
                        subtitle: m.description != null ? Text(m.description!) : null,
                        trailing: Text(m.price, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary)),
                      ),
                    )),
                if (biz.menu.isEmpty) const Text('Menu coming soon'),
                const SizedBox(height: 20),
                const Text('Reviews', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ...biz.reviews.map((r) => ListTile(
                      leading: CircleAvatar(child: Text(r.authorName[0])),
                      title: Text('${r.authorName} · ${r.rating}★'),
                      subtitle: Text(r.comment),
                    )),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () => MapsLauncher.openDirections(lat: biz.lat, lng: biz.lng, label: biz.name),
                  icon: const Icon(Icons.directions),
                  label: const Text('Google Maps'),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReservationRequestScreen(businessName: biz.name))),
                  child: const Text('Request reservation'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
