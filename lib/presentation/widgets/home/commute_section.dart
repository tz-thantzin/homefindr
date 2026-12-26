import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/place.dart';
import '../../../domain/models/property.dart';
import '../../../domain/models/property_filters.dart';
import '../../../domain/models/transit.dart';
import '../../view_models/home_view_model.dart';
import '../common/app_button.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/section_title.dart';
import '../common/select_field.dart';
import '../map/network_map.dart';
import '../map/network_painter.dart';

/// Pick a station and how far to ride. The part of the network within reach lights up.
class CommuteSection extends ConsumerStatefulWidget {
  const CommuteSection({super.key, required this.cityId});

  final String cityId;

  @override
  ConsumerState<CommuteSection> createState() => _CommuteSectionState();
}

class _CommuteSectionState extends ConsumerState<CommuteSection> {
  static const int _farthest = 8;

  /// Where most people of Bangkok change trains.
  static const String _usualStart = 'asok';

  String? _origin;
  int _stops = 2;

  /// The whole network first, to show which lines there are. Any choice moves in on it.
  bool _isClose = false;

  /// Another city starts at its busiest station.
  String _startOf(CityMap map, Map<String, int> homes) {
    if (map.stations.containsKey(_usualStart)) return _usualStart;
    final busiest = homes.entries.fold<MapEntry<String, int>?>(null, (best, entry) {
      return best == null || entry.value > best.value ? entry : best;
    });
    return busiest?.key ?? map.stations.keys.first;
  }

  @override
  Widget build(BuildContext context) {
    final deal = ref.watch(homeSearchProvider(widget.cityId).select((filters) => filters.deal));
    final map = ref.watch(cityMapProvider(widget.cityId)).value;
    final homes = ref.watch(homesByStationProvider((cityId: widget.cityId, deal: deal))).value;
    if (map == null || homes == null || !map.hasTrains) return const SizedBox.shrink();

    final origin = _origin ?? _startOf(map, homes);
    final reached = stationsWithin(map.links, origin, _stops);
    final total = reached.keys.fold(0, (total, id) => total + (homes[id] ?? 0));
    void choose(String station) => setState(() {
      _origin = station;
      _isClose = true;
    });

    final controls = _Controls(
      map: map,
      origin: origin,
      stops: _stops,
      farthest: _farthest,
      total: total,
      deal: deal,
      onOrigin: choose,
      onStops: (stops) => setState(() {
        _stops = stops;
        _isClose = true;
      }),
      onShow: () => context.go(
        RoutePath.searchFor(
          PropertyFilters(cityId: widget.cityId, deal: deal, near: origin, stops: _stops),
        ),
      ),
    );
    final lines = _LineKey(
      lines: map.linesByColour,
      onChoose: (id) => context.go(
        RoutePath.landing(PropertyFilters(cityId: widget.cityId, deal: deal, near: id)),
      ),
    );
    final network = NetworkMap(
      map: map,
      stations: [
        for (final station in map.stations.values)
          (id: station.id, name: context.nameOf(station), homes: homes[station.id] ?? 0),
      ],
      reached: reached,
      origin: origin,
      isClose: _isClose,
      onLook: (isClose) => setState(() => _isClose = isClose),
      onChoose: choose,
    );

    return Gutter(
      child: Container(
        padding: EdgeInsets.all(context.responsive(mobile: s20, tablet: s32, desktop: s40)),
        decoration: BoxDecoration(color: kNavy, borderRadius: BorderRadius.circular(kRadiusSheet)),
        child: context.isDesktop
            ? Stack(
                children: [
                  _beside(
                    Column(
                      spacing: s24,
                      children: [
                        controls,
                        const Divider(color: kNavyRule),
                        lines,
                      ],
                    ),
                    const SizedBox.shrink(),
                    align: CrossAxisAlignment.start,
                  ),
                  // As tall as the controls, so that the button of the map is level with their end.
                  Positioned.fill(
                    child: _beside(
                      const SizedBox.shrink(),
                      network,
                      align: CrossAxisAlignment.stretch,
                    ),
                  ),
                ],
              )
            : Column(spacing: s24, children: [controls, network, lines]),
      ),
    );
  }
}

Widget _beside(Widget controls, Widget map, {required CrossAxisAlignment align}) => Row(
  crossAxisAlignment: align,
  spacing: s48,
  children: [
    Expanded(flex: 4, child: controls),
    Expanded(flex: 7, child: map),
  ],
);

class _Controls extends StatelessWidget {
  const _Controls({
    required this.map,
    required this.origin,
    required this.stops,
    required this.farthest,
    required this.total,
    required this.deal,
    required this.onOrigin,
    required this.onStops,
    required this.onShow,
  });

  final CityMap map;
  final String origin;
  final int stops;
  final int farthest;
  final int total;
  final Deal deal;
  final ValueChanged<String> onOrigin;
  final ValueChanged<int> onStops;
  final VoidCallback onShow;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(words.commute_title, color: kAlabaster),
        const SizedBox(height: s12),
        Text(words.commute_how, style: context.bodyText.mutedOnNavy),
        const SizedBox(height: s24),
        SelectField<String>(
          label: words.commute_from,
          isOnNavy: true,
          options: [
            for (final place in map.places)
              if (place.kind == PlaceKind.station)
                (value: place.id, label: context.nameOf(place.name)),
          ],
          groupOf: (id) => context.nameOf(map.placeOf(id)!.line!),
          value: origin,
          onChanged: onOrigin,
        ),
        const SizedBox(height: s24),
        Row(
          children: [
            Expanded(child: Text(words.commute_ride, style: context.smallStrongText.onNavy)),
            Text(words.commute_stops(stops), style: context.bodyText.onNavy.tabular),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: kAlabaster,
            inactiveTrackColor: kNavyRule,
            padding: const EdgeInsets.symmetric(vertical: s12),
          ),
          child: Slider(
            max: farthest.toDouble(),
            divisions: farthest,
            value: stops.toDouble(),
            semanticFormatterCallback: (value) => words.commute_stops(value.round()),
            onChanged: (value) => onStops(value.round()),
          ),
        ),
        const SizedBox(height: s12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          spacing: s12,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(end: total.toDouble()),
              duration: context.prefersReducedMotion ? Duration.zero : kMotionTravel,
              curve: kMotionCurve,
              builder: (context, value, _) => Text(
                '${value.round()}',
                style: context.displayText.onNavy.copyWith(fontSize: tx48, height: 1.1),
              ),
            ),
            Flexible(
              child: Text(
                deal == Deal.rent ? words.homes_to_rent(total) : words.homes_to_buy(total),
                style: context.bodyText.onNavy,
              ),
            ),
          ],
        ),
        const SizedBox(height: s20),
        AppButton(
          label: words.commute_show,
          look: ButtonLook.bronze,
          isWide: true,
          onPressed: onShow,
        ),
      ],
    );
  }
}

/// Which colour is which line. Each one leads to the homes along it.
class _LineKey extends StatelessWidget {
  const _LineKey({required this.lines, required this.onChoose});

  final List<TransitLine> lines;
  final ValueChanged<String> onChoose;

  @override
  Widget build(BuildContext context) {
    return EvenGrid(
      columns: context.isTablet ? 3 : 2,
      gap: 0,
      children: [
        for (final line in lines)
          Row(
            spacing: s12,
            children: [
              Container(
                width: s28,
                height: s5,
                decoration: BoxDecoration(
                  color: lineColorOnNavy(line.colour),
                  borderRadius: BorderRadius.circular(s4),
                ),
              ),
              Expanded(
                child: TextLink(
                  context.nameOf(line),
                  style: context.smallText.onNavy,
                  onTap: () => onChoose(line.id),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
