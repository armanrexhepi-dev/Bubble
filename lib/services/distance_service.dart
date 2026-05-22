import 'dart:math';

import '../models/place.dart';

class DistanceService {
  static void applyDistance(Place place, double userLat, double userLng) {
    final km = _haversineKm(userLat, userLng, place.lat, place.lng);
    place.distanceKm = double.parse(km.toStringAsFixed(1));
    place.walkMinutes = (km / 5 * 60).round().clamp(3, 120);
    place.driveMinutes = (km / 25 * 60).round().clamp(2, 60);
  }

  static double _haversineKm(double lat1, double lng1, double lat2, double lng2) {
    const r = 6371.0;
    final dLat = _rad(lat2 - lat1);
    final dLng = _rad(lng2 - lng1);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_rad(lat1)) * cos(_rad(lat2)) * sin(dLng / 2) * sin(dLng / 2);
    return r * 2 * atan2(sqrt(a), sqrt(1 - a));
  }

  static double _rad(double deg) => deg * pi / 180;
}
