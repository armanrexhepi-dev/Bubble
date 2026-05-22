import 'package:url_launcher/url_launcher.dart';

class MapsLauncher {
  static Future<void> openDirections({
    required double lat,
    required double lng,
    String? label,
  }) async {
    final name = label != null ? Uri.encodeComponent(label) : '';
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=$lat,$lng&destination_place_id=$name',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  static Future<void> openRoute({
    required List<MapEntry<double, double>> stops,
  }) async {
    if (stops.isEmpty) return;
    final dest = stops.last;
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=${dest.key},${dest.value}',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
