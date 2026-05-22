import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../theme/app_theme.dart';
import '../../utils/maps_launcher.dart';
import '../../widgets/bubble_card.dart';
import '../../widgets/place_card.dart';
import '../../widgets/section_header.dart';
import '../bubble/bubble_detail_screen.dart';
import '../business/business_profile_screen.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final places = appState.places;
    final bubbles = appState.openBubbles;

    return Column(
        children: [
          _MapPreview(places: places, bubbles: bubbles),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const SectionHeader(title: 'Nearby · events & places'),
                ...places.map(
                  (p) => PlaceCard(
                    place: p,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BusinessProfileScreen(placeId: p.id))),
                    onDirections: () => MapsLauncher.openDirections(lat: p.lat, lng: p.lng, label: p.name),
                  ),
                ),
                const SectionHeader(title: 'Open Bubbles on map'),
                ...bubbles.map(
                  (b) => BubbleCard(
                    bubble: b,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BubbleDetailScreen(bubbleId: b.id))),
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
    );
  }
}

class _MapPreview extends StatelessWidget {
  const _MapPreview({required this.places, required this.bubbles});
  final List places;
  final List bubbles;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F4F8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFB8D4E3)),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _GridPainter()),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.my_location_rounded, color: AppTheme.primary, size: 28),
                const SizedBox(height: 8),
                Text('Prishtina · ${places.length} places · ${bubbles.length} Bubbles', style: const TextStyle(fontWeight: FontWeight.w600)),
                const Text('MVP map preview — pins below', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                const SizedBox(height: 8),
                FilledButton.tonalIcon(
                  onPressed: () => MapsLauncher.openDirections(lat: 42.6629, lng: 21.1655, label: 'Prishtina'),
                  icon: const Icon(Icons.directions_rounded, size: 18),
                  label: const Text('Open in Google Maps'),
                ),
              ],
            ),
          ),
          ...List.generate(places.length.clamp(0, 5), (i) {
            final offsets = [
              const Offset(40, 50),
              const Offset(120, 80),
              const Offset(200, 45),
              const Offset(80, 140),
              const Offset(250, 120),
            ];
            return Positioned(
              left: offsets[i % offsets.length].dx,
              top: offsets[i % offsets.length].dy,
              child: const Icon(Icons.location_on, color: AppTheme.coral, size: 28),
            );
          }),
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFFCBD5E1).withValues(alpha: 0.3)..strokeWidth = 1;
    for (var i = 0.0; i < size.width; i += 24) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (var i = 0.0; i < size.height; i += 24) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
