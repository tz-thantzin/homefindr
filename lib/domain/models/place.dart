import '../../core/utils/geo.dart';
import 'building.dart';
import 'named.dart';
import 'transit.dart';

enum PlaceKind { district, line, station, mall, building }

/// Anything you can search near. The [id] is the one the API expects.
class Place {
  const Place({required this.id, required this.kind, required this.name, this.line});

  Place.district(Area area) : this(id: districtId(area.id), kind: PlaceKind.district, name: area);
  Place.mall(Area center) : this(id: 'mall-${center.id}', kind: PlaceKind.mall, name: center);

  final String id;
  final PlaceKind kind;
  final Named name;

  /// The line this station is listed under.
  final TransitLine? line;

  /// Prefixed because some districts share a name with a station.
  static String districtId(String areaId) => 'district-$areaId';
}

/// Track between two stations. The line is null for a walking transfer.
typedef TrackSegment = ({Station from, Station to, TransitLine? line});

/// The transit network, buildings and malls of a city.
class CityMap {
  CityMap({required this.lines, required this.links, required this.buildings, required this.malls});

  final List<TransitLine> lines;
  final List<StationLink> links;
  final List<Building> buildings;
  final List<Area> malls;

  bool get hasTrains => lines.isNotEmpty;

  /// Unique stations by ID. Interchanges appear on several lines.
  late final Map<String, Station> stations = {
    for (final line in lines)
      for (final station in line.stations) station.id: station,
  };

  /// Built from links rather than stop order, because lines can branch.
  late final List<TrackSegment> tracks = _listTracks();

  /// One line per color, for the legend. Branches share the color of their main line.
  late final List<TransitLine> linesByColour = {
    for (final line in lines.reversed) line.colour: line,
  }.values.toList().reversed.toList();

  late final Map<String, Building> buildingsById = {
    for (final building in buildings) building.id: building,
  };

  /// Null for areas such as districts, which have no single position.
  GeoPoint? positionOf(String? placeId) =>
      stations[placeId]?.position ?? buildingsById[placeId]?.position;

  late final List<Area> districts = {for (final building in buildings) ?building.district}.toList()
    ..sort((a, b) => a.nameEn.compareTo(b.nameEn));

  /// All searchable places. An interchange is only listed under the first line that stops there.
  late final List<Place> places = _listPlaces();

  late final Map<String, Place> _placesById = {for (final place in places) place.id: place};

  Place? placeOf(String? id) => _placesById[id];

  List<TrackSegment> _listTracks() {
    final linesAt = <String, List<TransitLine>>{};
    for (final line in lines) {
      for (final station in line.stations) {
        linesAt.putIfAbsent(station.id, () => []).add(line);
      }
    }
    return [
      for (final StationLink(:fromId, :toId, :stops) in links)
        // Links are stored in both directions. Draw each pair once.
        if (fromId.compareTo(toId) < 0)
          if ((stations[fromId], stations[toId]) case (final from?, final to?))
            (
              from: from,
              to: to,
              line: stops == 0 ? null : linesAt[fromId]!.where(linesAt[toId]!.contains).firstOrNull,
            ),
    ];
  }

  List<Place> _listPlaces() {
    final listed = <String>{};
    return [
      for (final district in districts) Place.district(district),
      for (final line in lines) ...[
        Place(id: line.id, kind: PlaceKind.line, name: line, line: line),
        for (final station in line.stations)
          if (listed.add(station.id))
            Place(id: station.id, kind: PlaceKind.station, name: station, line: line),
      ],
      for (final mall in malls) Place.mall(mall),
      for (final building in buildings)
        Place(id: building.id, kind: PlaceKind.building, name: building),
    ];
  }
}
