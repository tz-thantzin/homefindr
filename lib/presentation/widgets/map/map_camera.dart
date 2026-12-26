import 'dart:math' as math;

import 'package:flutter/painting.dart';

import '../../../core/utils/geo.dart';

typedef MapCamera = ({GeoPoint centre, double zoom});

/// Room for the prices, which stand above and beside their buildings.
const EdgeInsets _padding = EdgeInsets.fromLTRB(48, 40, 48, 64);

/// One building still needs its street around it.
const double _mostZoom = 15;

/// How wide the whole world is at zoom 0.
const double _world = 512;

/// Around a place where nothing matches, and over a whole city.
const double kPlaceZoom = 14;
const double kCityZoom = 12;

/// Shows every one of [points] in a frame of [size], as close as they fit.
MapCamera cameraFor(Iterable<GeoPoint> points, Size size) {
  final spots = points.map(_toWorld).toList();
  final area = spots
      .map((spot) => spot & Size.zero)
      .reduce((area, spot) => area.expandToInclude(spot));
  final room = _padding.deflateSize(size);

  double zoomFor(double length, double space) =>
      length == 0 ? _mostZoom : math.log(math.max(space, 1) / (length * _world)) / math.ln2;
  final zoom = [
    zoomFor(area.width, room.width),
    zoomFor(area.height, room.height),
    _mostZoom,
  ].reduce(math.min);

  // The padding is not the same on all sides, so the middle of the frame is not that of the homes.
  final pixel = 1 / (_world * math.pow(2, zoom));
  final off = Offset(_padding.right - _padding.left, _padding.bottom - _padding.top) / 2 * pixel;
  return (centre: _toEarth(area.center + off), zoom: zoom);
}

/// The Mercator projection of the street map, where the whole world is 1 wide and 1 high.
Offset _toWorld(GeoPoint point) {
  final lat = point.lat * math.pi / 180;
  return Offset(
    (point.lon + 180) / 360,
    (1 - math.log(math.tan(lat) + 1 / math.cos(lat)) / math.pi) / 2,
  );
}

GeoPoint _toEarth(Offset spot) {
  final north = math.pi * (1 - 2 * spot.dy);
  return (
    lat: math.atan((math.exp(north) - math.exp(-north)) / 2) * 180 / math.pi,
    lon: spot.dx * 360 - 180,
  );
}
