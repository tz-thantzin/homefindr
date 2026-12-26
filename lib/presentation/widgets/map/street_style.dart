import '../../../core/constants/constant_colors.dart';
import '../../../core/network/api_client.dart';
import '../../../domain/models/place.dart';

/// Streets in the colours of the brand, with the train lines of the city on top.
///
/// Without [streets] the lines lie on plain land.
Json streetStyle(Json? streets, List<TrackSegment> tracks) {
  final base = streets ?? _plainLand;
  return {
    ...base,
    'sources': {
      ...base['sources'] as Json,
      _trains: {
        'type': 'geojson',
        // Simplifying a line would drop the stations on its straight stretches.
        'tolerance': 0,
        'data': _linesOf(tracks),
      },
    },
    'layers': [
      for (final layer in (base['layers'] as List).cast<Json>()) _repaint(layer),
      {
        'id': 'train-lines',
        'type': 'line',
        'source': _trains,
        'layout': {'line-cap': 'round'},
        'paint': {
          'line-color': ['get', 'colour'],
          'line-width': 4,
        },
      },
      {
        'id': kTopLayer,
        'type': 'circle',
        'source': _trains,
        'paint': {
          'circle-radius': 5,
          'circle-color': hexOf(kAlabaster),
          'circle-stroke-color': ['get', 'colour'],
          'circle-stroke-width': 2.5,
        },
      },
    ],
  };
}

/// The last layer of the style. Once it is there, more can go on top.
const String kTopLayer = 'train-stops';

const String _trains = 'trains';

const Json _plainLand = {
  'version': 8,
  'sources': <String, dynamic>{},
  'layers': [
    {'id': 'background', 'type': 'background'},
  ],
};

final RegExp _green = RegExp('park|wood|grass');

Json _repaint(Json layer) {
  final id = layer['id'] as String;
  final paint = switch (layer['type']) {
    'background' => {'background-color': hexOf(kMapLand)},
    'symbol' => {'text-color': hexOf(kNavyMuted)},
    'fill' when id.contains('water') => {'fill-color': hexOf(kMapWater)},
    'fill' when _green.hasMatch(id) => {'fill-color': hexOf(kMapPark)},
    'fill' => {'fill-color': hexOf(kMapLand)},
    _ => null,
  };
  if (paint == null) return layer;
  return {
    ...layer,
    'paint': {...?layer['paint'] as Json?, ...paint},
  };
}

/// Each line in the colour of its own signs, so that people know it at a glance.
Json _linesOf(List<TrackSegment> tracks) {
  final byColour = <String, List<List<List<double>>>>{};
  for (final (:from, :to, :line) in tracks) {
    // A walk between two stations is not a ride.
    if (line == null) continue;
    byColour.putIfAbsent(line.colour, () => []).add([
      for (final station in [from, to]) [station.position.lon, station.position.lat],
    ]);
  }
  return {
    'type': 'FeatureCollection',
    'features': [
      for (final MapEntry(key: colour, value: segments) in byColour.entries)
        {
          'type': 'Feature',
          'properties': {'colour': colour},
          'geometry': {'type': 'MultiLineString', 'coordinates': segments},
        },
    ],
  };
}
