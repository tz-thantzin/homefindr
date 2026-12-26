import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/utils/geo.dart';
import 'named.dart';

part 'transit.freezed.dart';
part 'transit.g.dart';

@freezed
abstract class Station with _$Station implements Named {
  const Station._();

  const factory Station({
    required String id,
    required String nameEn,
    required String nameTh,
    required double lat,
    required double lon,
  }) = _Station;

  factory Station.fromJson(Map<String, dynamic> json) => _$StationFromJson(json);

  GeoPoint get position => (lat: lat, lon: lon);
}

@freezed
abstract class TransitLine with _$TransitLine implements Named {
  const factory TransitLine({
    required String id,
    required String nameEn,
    required String nameTh,

    /// As on the signs, such as `#65B724`.
    required String colour,

    /// In the order the train calls at them.
    @JsonKey(name: 'stops', fromJson: _stationsOfStops) required List<Station> stations,
  }) = _TransitLine;

  factory TransitLine.fromJson(Map<String, dynamic> json) => _$TransitLineFromJson(json);
}

List<Station> _stationsOfStops(List<dynamic> stops) => [
  for (final stop in stops.cast<Map<String, dynamic>>())
    Station.fromJson(stop['station'] as Map<String, dynamic>),
];

/// One hop of the network. Changing lines on foot costs no stops.
@freezed
abstract class StationLink with _$StationLink {
  const factory StationLink({required String fromId, required String toId, required int stops}) =
      _StationLink;

  factory StationLink.fromJson(Map<String, dynamic> json) => _$StationLinkFromJson(json);
}

/// How many stops away each station is, up to a limit. The database answers the same question for
/// a search, so the two have to agree.
Map<String, int> stationsWithin(List<StationLink> links, String origin, int most) {
  final reached = {origin: 0};
  // At zero stops a search returns the station alone, without its interchange.
  if (most == 0) return reached;

  var frontier = {origin};
  while (frontier.isNotEmpty) {
    final next = <String>{};
    for (final link in links) {
      if (!frontier.contains(link.fromId)) continue;
      final total = reached[link.fromId]! + link.stops;
      final known = reached[link.toId];
      if (total > most || (known != null && total >= known)) continue;
      reached[link.toId] = total;
      next.add(link.toId);
    }
    frontier = next;
  }
  return reached;
}
