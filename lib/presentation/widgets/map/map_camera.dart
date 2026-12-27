import 'dart:math' as math;

import 'package:flutter/painting.dart';

import '../../../core/utils/geo.dart';

typedef MapCamera = ({GeoPoint centre, double zoom});

/// Leaves room for the pins, which extend above and to the sides of their building.
const EdgeInsets _padding = EdgeInsets.fromLTRB(48, 40, 48, 64);

/// Upper limit, so a single building still shows some of its surroundings.
const double _maxZoom = 15;

/// World width in pixels at zoom 0.
const double _worldSize = 512;

/// Defaults for when there are no pins to fit.
const double kPlaceZoom = 14;
const double kCityZoom = 12;

/// Fits all [points] into [size].
MapCamera cameraFor(Iterable<GeoPoint> points, Size size) {
  final projected = points.map(_project).toList();
  final area = projected
      .map((point) => point & Size.zero)
      .reduce((area, point) => area.expandToInclude(point));
  final viewport = _padding.deflateSize(size);

  double zoomFor(double length, double space) =>
      length == 0 ? _maxZoom : math.log(math.max(space, 1) / (length * _worldSize)) / math.ln2;
  final zoom = [
    zoomFor(area.width, viewport.width),
    zoomFor(area.height, viewport.height),
    _maxZoom,
  ].reduce(math.min);

  // The insets are uneven, so shift the center to compensate.
  final pixelSize = 1 / (_worldSize * math.pow(2, zoom));
  final offset =
      Offset(_padding.right - _padding.left, _padding.bottom - _padding.top) / 2 * pixelSize;
  return (centre: _unproject(area.center + offset), zoom: zoom);
}

/// Web Mercator, normalized to the range 0 to 1 on both axes.
Offset _project(GeoPoint point) {
  final lat = point.lat * math.pi / 180;
  return Offset(
    (point.lon + 180) / 360,
    (1 - math.log(math.tan(lat) + 1 / math.cos(lat)) / math.pi) / 2,
  );
}

GeoPoint _unproject(Offset point) {
  final y = math.pi * (1 - 2 * point.dy);
  return (
    lat: math.atan((math.exp(y) - math.exp(-y)) / 2) * 180 / math.pi,
    lon: point.dx * 360 - 180,
  );
}
