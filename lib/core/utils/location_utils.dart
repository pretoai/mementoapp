// ignore_for_file: avoid_print

import 'dart:math';
import 'package:geocoding/geocoding.dart';

class LocationUtils {
  static Future<String> getLocationName(double latitude, double longitude) async {
    try {
      final placemarks = await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        final parts = [
          if (place.locality?.isNotEmpty == true) place.locality,
          if (place.subAdministrativeArea?.isNotEmpty == true) place.subAdministrativeArea,
          if (place.administrativeArea?.isNotEmpty == true) place.administrativeArea,
        ];
        return parts.isNotEmpty ? parts.first! : 'Unknown Location';
      }
      return 'Unknown Location';
    } catch (e) {
      print('Error getting location name: $e');
      return 'Unknown Location';
    }
  }

  static String getTimeZone(double latitude, double longitude) {
    // TODO: Implement timezone lookup based on coordinates
    return 'UTC';
  }

  static double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const radius = 6371e3; // Earth's radius in meters
    final phi1 = lat1 * pi / 180;
    final phi2 = lat2 * pi / 180;
    final deltaPhi = (lat2 - lat1) * pi / 180;
    final deltaLambda = (lon2 - lon1) * pi / 180;

    final a = sin(deltaPhi / 2) * sin(deltaPhi / 2) +
        cos(phi1) * cos(phi2) * sin(deltaLambda / 2) * sin(deltaLambda / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return radius * c; // Distance in meters
  }

  static bool isNearby(double lat1, double lon1, double lat2, double lon2, {double threshold = 100}) {
    return calculateDistance(lat1, lon1, lat2, lon2) <= threshold;
  }

  static String getElevationDescription(double altitude) {
    if (altitude < 100) return 'at ground level';
    if (altitude < 500) return 'at a slight elevation';
    if (altitude < 1000) return 'at moderate elevation';
    if (altitude < 2000) return 'at high elevation';
    return 'at very high elevation';
  }
} 