import '../data/mock_data.dart';
import 'browser_location_stub.dart'
    if (dart.library.html) 'browser_location_web.dart';

class LocationService {
  static bool enabled = false;
  static double userLat = prishtinaLat;
  static double userLng = prishtinaLng;
  static String? error;

  static Future<bool> setEnabled(bool value) async {
    enabled = value;
    error = null;
    if (value) {
      final position = await getBrowserPosition();
      if (position == null) {
        enabled = false;
        error = 'Location permission was denied or unavailable.';
        return false;
      }
      userLat = position.latitude;
      userLng = position.longitude;
    } else {
      userLat = prishtinaLat;
      userLng = prishtinaLng;
    }
    return enabled;
  }

  static Future<void> refresh() async {
    if (!enabled) return;
    final position = await getBrowserPosition();
    if (position == null) {
      error = 'Could not refresh your current location.';
      return;
    }
    error = null;
    userLat = position.latitude;
    userLng = position.longitude;
  }
}
