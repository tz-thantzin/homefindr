import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../domain/models/building.dart';
import '../../../domain/models/property.dart';
import '../common/app_glyph.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/rolling_number.dart';
import '../common/section_title.dart';
import '../property/building_elevation.dart';
import '../property/property_card.dart';

/// Ride it up and down the building, and each floor shows its homes.
class Lift extends StatefulWidget {
  const Lift({super.key, required this.building, required this.homes, this.askedFloor});

  final Building building;
  final List<Property> homes;

  /// Where to start. The lowest floor with a home when null.
  final int? askedFloor;

  @override
  State<Lift> createState() => _LiftState();
}

class _LiftState extends State<Lift> {
  late int _floor = _startFloor();

  int _startFloor() {
    final asked = widget.askedFloor;
    if (asked != null && asked >= 1 && asked <= widget.building.floors) return asked;
    return widget.homes.map((home) => home.floor).nonNulls.fold<int?>(null, (lowest, floor) {
          return lowest == null || floor < lowest ? floor : lowest;
        }) ??
        1;
  }

  void _rideTo(int floor) {
    if (floor != _floor) setState(() => _floor = floor);
  }

  @override
  Widget build(BuildContext context) {
    final byFloor = <int, List<Property>>{};
    for (final home in widget.homes) {
      if (home.floor case final floor?) byFloor.putIfAbsent(floor, () => []).add(home);
    }
    final here = byFloor[_floor] ?? const <Property>[];
    final title = context.localization.floor_homes(_floor, here.length);

    final shaft = _LiftPanel(
      building: widget.building,
      lit: {for (final MapEntry(:key, :value) in byFloor.entries) key: value.length},
      floor: _floor,
      floorLabel: title,
      onRide: _rideTo,
    );
    final floor = _FloorHomes(
      title: title,
      litFloors: byFloor.keys.toList()..sort(),
      floor: _floor,
      homes: here,
      onRide: _rideTo,
    );

    return Gutter(
      child: context.isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: s32,
              children: [
                Expanded(flex: 5, child: shaft),
                Expanded(flex: 6, child: floor),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: s32,
              children: [shaft, floor],
            ),
    );
  }
}

/// The number of the floor beside the building.
class _LiftPanel extends StatelessWidget {
  const _LiftPanel({
    required this.building,
    required this.lit,
    required this.floor,
    required this.floorLabel,
    required this.onRide,
  });

  final Building building;
  final Map<int, int> lit;
  final int floor;
  final String floorLabel;
  final ValueChanged<int> onRide;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final padding = context.isMobile ? s20 : s32;
    final numberSize = (context.screenWidth * 0.06).clamp(56.0, 88.0);
    final height = context.isDesktop
        ? math.min(context.screenHeight - s32, 704.0) - padding * 2
        : math.min(context.screenHeight * 0.58, 544.0);

    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(color: kNavy, borderRadius: BorderRadius.circular(kRadiusSheet)),
      child: SizedBox(
        height: math.max(height, 320),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          spacing: context.isMobile ? s12 : s24,
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.topLeft,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionTitle(words.lift_title, color: kAlabaster),
                      const SizedBox(height: s12),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 280),
                        child: Text(words.lift_how, style: context.bodyText.mutedOnNavy),
                      ),
                      SizedBox(height: context.isDesktop ? s56 : s32),
                      Text(words.floor, style: context.bodyText.onNavy),
                      RollingNumber(
                        floor,
                        style: context.displayText.onNavy.copyWith(
                          fontSize: numberSize,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            LiftShaft(
              building: building,
              lit: lit,
              floor: floor,
              floorLabel: floorLabel,
              widest: context.isDesktop ? 256 : 144,
              onRide: onRide,
            ),
          ],
        ),
      ),
    );
  }
}

/// The building with a knob at its side. Drag anywhere along it, or use the keys.
class LiftShaft extends StatefulWidget {
  const LiftShaft({
    super.key,
    required this.building,
    required this.lit,
    required this.floor,
    required this.floorLabel,
    required this.widest,
    required this.onRide,
  });

  final Building building;
  final Map<int, int> lit;
  final int floor;

  /// The floor and its homes in words.
  final String floorLabel;

  /// A low building would otherwise take the whole panel.
  final double widest;
  final ValueChanged<int> onRide;

  @override
  State<LiftShaft> createState() => _LiftShaftState();
}

class _LiftShaftState extends State<LiftShaft> {
  static const double _railWidth = s56;
  static const int _leap = 5;

  bool _isDragging = false;
  bool _isFocused = false;

  int get _floors => widget.building.floors;

  static final Map<LogicalKeyboardKey, int> _steps = {
    LogicalKeyboardKey.arrowUp: 1,
    LogicalKeyboardKey.arrowRight: 1,
    LogicalKeyboardKey.arrowDown: -1,
    LogicalKeyboardKey.arrowLeft: -1,
    LogicalKeyboardKey.pageUp: _leap,
    LogicalKeyboardKey.pageDown: -_leap,
  };

  void _rideBy(int step) => widget.onRide((widget.floor + step).clamp(1, _floors));

  KeyEventResult _rideByKey(FocusNode _, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    switch (event.logicalKey) {
      case LogicalKeyboardKey.home:
        widget.onRide(1);
      case LogicalKeyboardKey.end:
        widget.onRide(_floors);
      case final key when _steps.containsKey(key):
        _rideBy(_steps[key]!);
      default:
        return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final drawing = BuildingElevation.sizeOf(widget.building);
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = math.min(
          constraints.maxHeight / drawing.height,
          widget.widest / drawing.width,
        );
        final Size(:width, :height) = drawing * scale;
        void rideTo(Offset position) =>
            widget.onRide(BuildingElevation.floorAt(position.dy / height, _floors));

        return Semantics(
          slider: true,
          label: context.localization.floor,
          value: widget.floorLabel,
          increasedValue: '${math.min(widget.floor + 1, _floors)}',
          decreasedValue: '${math.max(widget.floor - 1, 1)}',
          onIncrease: () => _rideBy(1),
          onDecrease: () => _rideBy(-1),
          child: Focus(
            onKeyEvent: _rideByKey,
            onFocusChange: (isFocused) => setState(() => _isFocused = isFocused),
            child: MouseRegion(
              cursor: _isDragging ? SystemMouseCursors.grabbing : SystemMouseCursors.grab,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                // Down, not start: a press takes the lift there without any dragging.
                onVerticalDragDown: (details) => rideTo(details.localPosition),
                onVerticalDragStart: (_) => setState(() => _isDragging = true),
                onVerticalDragUpdate: (details) => rideTo(details.localPosition),
                onVerticalDragEnd: (_) => setState(() => _isDragging = false),
                onVerticalDragCancel: () => setState(() => _isDragging = false),
                child: SizedBox(
                  width: width + _railWidth,
                  height: height,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        left: 0,
                        width: width,
                        height: height,
                        child: BuildingElevation(
                          building: widget.building,
                          currentFloor: widget.floor,
                          lit: widget.lit,
                        ),
                      ),
                      AnimatedPositioned(
                        duration: _isDragging || context.prefersReducedMotion
                            ? const Duration(milliseconds: 75)
                            : kMotionTravel,
                        curve: kMotionCurve,
                        left: width,
                        top:
                            BuildingElevation.placeOf(widget.floor, _floors) * height -
                            kTouchTarget / 2,
                        child: _Knob(isHeld: _isDragging, isFocused: _isFocused),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Knob extends StatelessWidget {
  const _Knob({required this.isHeld, required this.isFocused});

  final bool isHeld;
  final bool isFocused;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: s12, height: s2, color: kBronze),
        AnimatedScale(
          duration: kMotionQuick,
          scale: isHeld ? 1.1 : 1,
          child: Container(
            width: kTouchTarget,
            height: kTouchTarget,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: kBronze,
              shape: BoxShape.circle,
              border: isFocused ? Border.all(color: kAlabaster, width: s2) : null,
            ),
            child: const GlyphIcon(AppGlyph.ride, height: s20),
          ),
        ),
      ],
    );
  }
}

/// The floors with a light, and the homes on the one where the lift is.
class _FloorHomes extends StatelessWidget {
  const _FloorHomes({
    required this.title,
    required this.litFloors,
    required this.floor,
    required this.homes,
    required this.onRide,
  });

  final String title;
  final List<int> litFloors;
  final int floor;
  final List<Property> homes;
  final ValueChanged<int> onRide;

  @override
  Widget build(BuildContext context) {
    final cards = [for (final home in homes) PropertyCard(key: ValueKey(home.id), property: home)];
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 448),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            liveRegion: true,
            header: true,
            child: Text(title, style: context.titleText.copyWith(fontWeight: semiBold)),
          ),
          const SizedBox(height: s16),
          Semantics(
            container: true,
            label: context.localization.lit_floors,
            child: Wrap(
              spacing: s8,
              runSpacing: s8,
              children: [
                for (final lit in litFloors)
                  _FloorButton(floor: lit, isCurrent: lit == floor, onTap: () => onRide(lit)),
              ],
            ),
          ),
          const SizedBox(height: s24),
          if (cards.isNotEmpty)
            TweenAnimationBuilder(
              // Another floor, so its homes arrive anew.
              key: ValueKey(floor),
              duration: context.prefersReducedMotion ? Duration.zero : kMotionSettle,
              curve: kMotionCurve,
              tween: Tween<double>(begin: 0, end: 1),
              builder: (context, arrived, child) => Opacity(
                opacity: arrived,
                child: Transform.translate(offset: Offset(0, s16 * (1 - arrived)), child: child),
              ),
              child: cards.length > 1
                  ? EvenGrid(columns: context.isMobile ? 1 : 2, children: cards)
                  : ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 672),
                      child: EvenGrid(columns: 1, children: cards),
                    ),
            ),
        ],
      ),
    );
  }
}

class _FloorButton extends StatelessWidget {
  const _FloorButton({required this.floor, required this.isCurrent, required this.onTap});

  final int floor;
  final bool isCurrent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      isSelected: isCurrent,
      label: context.localization.go_to_floor(floor),
      builder: (context, isHovered) => AnimatedContainer(
        duration: kMotionQuick,
        width: kTouchTarget,
        height: kTouchTarget,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isCurrent ? kNavy : kPaper,
          borderRadius: BorderRadius.circular(kRadiusControl),
          border: Border.all(color: isCurrent || isHovered ? kNavy : kOutline),
        ),
        child: ExcludeSemantics(
          child: Text(
            '$floor',
            style: context.bodyText.tabular.copyWith(color: isCurrent ? kAlabaster : kNavy),
          ),
        ),
      ),
    );
  }
}
