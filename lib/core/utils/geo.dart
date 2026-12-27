import 'dart:math' as math;

/// A coordinate in degrees.
typedef GeoPoint = ({double lat, double lon});

const double _earthRadius = 6371000;

double _radians(double degrees) => degrees * math.pi / 180;

/// Straight-line distance (haversine).
double metresBetween(GeoPoint one, GeoPoint other) {
  final dLat = _radians(other.lat - one.lat);
  final dLon = _radians(other.lon - one.lon);
  final a =
      math.pow(math.sin(dLat / 2), 2) +
      math.cos(_radians(one.lat)) * math.cos(_radians(other.lat)) * math.pow(math.sin(dLon / 2), 2);
  return 2 * _earthRadius * math.asin(math.sqrt(a));
}
