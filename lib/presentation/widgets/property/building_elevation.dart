import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../domain/models/building.dart';

/// The building from the street. Purely a picture: whatever shows it also says it in words.
class BuildingElevation extends StatelessWidget {
  const BuildingElevation({
    super.key,
    required this.building,
    this.currentFloor,
    this.lit = const {},
  });

  final Building building;

  /// The floor that stands out.
  final int? currentFloor;

  /// How many windows have a light, by floor.
  final Map<int, int> lit;

  static Size sizeOf(Building building) =>
      Size(_ElevationPainter.width, _ElevationPainter.heightOf(building.floors));

  /// The middle of a floor, as a share of the height from the top.
  static double placeOf(int floor, int floors) =>
      (_ElevationPainter._roof + (floors - floor + 0.5) * _ElevationPainter._storey) /
      _ElevationPainter.heightOf(floors);

  /// The floor at a share of the height. Above the roof is the top floor, below ground the first.
  static int floorAt(double share, int floors) {
    final below = share * _ElevationPainter.heightOf(floors) - _ElevationPainter._roof;
    return (floors - (below / _ElevationPainter._storey).floor()).clamp(1, floors);
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: FittedBox(
        alignment: Alignment.bottomCenter,
        child: CustomPaint(
          size: sizeOf(building),
          painter: _ElevationPainter(
            building: building,
            currentFloor: currentFloor,
            lit: lit.isEmpty && currentFloor != null ? {currentFloor!: 1} : lit,
          ),
        ),
      ),
    );
  }
}

class _ElevationPainter extends CustomPainter {
  const _ElevationPainter({required this.building, required this.currentFloor, required this.lit});

  static const double width = 160;
  static const double _storey = 12;
  static const double _roof = 30;
  static const double _ground = 6;

  static double heightOf(int floors) => _roof + floors * _storey + _ground;

  final Building building;
  final int? currentFloor;
  final Map<int, int> lit;

  @override
  void paint(Canvas canvas, Size size) {
    final Building(:floors, :unitsPerFloor, :crown, :glazing) = building;
    final frame = Paint()..color = kNavyRule;
    final wall = Paint()..color = kNavyRaised;

    canvas
      ..drawPath(_crownPath(crown), frame)
      ..drawRect(Rect.fromLTWH(0, _roof, width, floors * _storey + _ground), wall);

    final (glassWidth, glassHeight) = switch (glazing) {
      Glazing.punched => (0.5, 5.5),
      Glazing.ribbon => (0.94, 5.0),
      Glazing.tall => (0.62, 9.0),
    };
    final bay = (width - 12) / unitsPerFloor;

    for (var floor = floors; floor > 0; floor--) {
      final top = _roof + (floors - floor) * _storey;
      final isCurrent = floor == currentFloor;
      if (isCurrent) {
        canvas.drawRect(Rect.fromLTWH(0, top, width, _storey), Paint()..color = kBronze);
      }
      for (var unit = 0; unit < unitsPerFloor; unit++) {
        // The same floor always lights the same windows.
        final isLit = (unit * 3 + floor) % unitsPerFloor < (lit[floor] ?? 0);
        canvas.drawRect(
          Rect.fromLTWH(
            6 + unit * bay + bay * (1 - glassWidth) / 2,
            top + (_storey - glassHeight) / 2,
            bay * glassWidth,
            glassHeight,
          ),
          Paint()
            ..color = switch ((isLit, isCurrent)) {
              (true, _) => kLamp,
              (_, true) => kNavy,
              _ => kNavyRule,
            },
        );
      }
    }
  }

  static Path _crownPath(Crown crown) => switch (crown) {
    Crown.tank => Path()..addRect(const Rect.fromLTWH(52, 14, 40, 16)),
    Crown.steps =>
      Path()
        ..addRect(const Rect.fromLTWH(20, 20, 120, 10))
        ..addRect(const Rect.fromLTWH(46, 9, 68, 11)),
    Crown.slope => Path()..addPolygon(const [Offset(0, 30), Offset(160, 8), Offset(160, 30)], true),
    Crown.mast =>
      Path()
        ..addRect(const Rect.fromLTWH(58, 18, 44, 12))
        ..addRect(const Rect.fromLTWH(78, 0, 4, 18)),
  };

  @override
  bool shouldRepaint(_ElevationPainter old) {
    return old.building != building || old.currentFloor != currentFloor || !mapEquals(old.lit, lit);
  }
}
