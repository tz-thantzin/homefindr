import '../../../core/constants/constant_colors.dart';
import '../../../core/network/api_client.dart';
import '../../../domain/models/place.dart';

/// Recolors the base map to match the brand and draws the city's train lines on top.
///
/// Falls back to a blank background if [streets] is null.
Json streetStyle(Json? streets, List<TrackSegment> tracks) {
  final base = streets ?? _fallbackStyle;
  return {
    ...base,
    'sources': {
      ...base['sources'] as Json,
      _trainSource: {
        'type': 'geojson',
        // Simplification would drop stations along straight sections.
        'tolerance': 0,
        'data': _trainLineFeatures(tracks),
      },
    },
    'layers': [
      for (final layer in (base['layers'] as List).cast<Json>()) _recolor(layer),
      {
        'id': 'train-lines',
        'type': 'line',
        'source': _trainSource,
        'layout': {'line-cap': 'round'},
        'paint': {
          'line-color': ['get', 'colour'],
          'line-width': 4,
        },
      },
      {
        'id': kTopLayer,
        'type': 'circle',
        'source': _trainSource,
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

/// Top layer of the style. When this exists, the style is ready for more layers.
const String kTopLayer = 'train-stops';

const String _trainSource = 'trains';

const Json _fallbackStyle = {
  'version': 8,
  'sources': <String, dynamic>{},
  'layers': [
    {'id': 'background', 'type': 'background'},
  ],
};

final RegExp _parkPattern = RegExp('park|wood|grass');

Json _recolor(Json layer) {
  final id = layer['id'] as String;
  final paint = switch (layer['type']) {
    'background' => {'background-color': hexOf(kMapLand)},
    'symbol' => {'text-color': hexOf(kNavyMuted)},
    'fill' when id.contains('water') => {'fill-color': hexOf(kMapWater)},
    'fill' when _parkPattern.hasMatch(id) => {'fill-color': hexOf(kMapPark)},
    'fill' => {'fill-color': hexOf(kMapLand)},
    _ => null,
  };
  if (paint == null) return layer;
  return {
    ...layer,
    'paint': {...?layer['paint'] as Json?, ...paint},
  };
}

/// One feature per line color.
Json _trainLineFeatures(List<TrackSegment> tracks) {
  final segmentsByColor = <String, List<List<List<double>>>>{};
  for (final (:from, :to, :line) in tracks) {
    // Walking transfers aren't drawn.
    if (line == null) continue;
    segmentsByColor.putIfAbsent(line.colour, () => []).add([
      for (final station in [from, to]) [station.position.lon, station.position.lat],
    ]);
  }
  return {
    'type': 'FeatureCollection',
    'features': [
      for (final MapEntry(key: color, value: segments) in segmentsByColor.entries)
        {
          'type': 'Feature',
          'properties': {'colour': color},
          'geometry': {'type': 'MultiLineString', 'coordinates': segments},
        },
    ],
  };
}
