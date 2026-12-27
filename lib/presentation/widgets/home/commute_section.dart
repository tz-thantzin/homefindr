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

/// Shows which part of the network is within reach of a station.
class CommuteSection extends ConsumerStatefulWidget {
  const CommuteSection({super.key, required this.cityId});

  final String cityId;

  @override
  ConsumerState<CommuteSection> createState() => _CommuteSectionState();
}

class _CommuteSectionState extends ConsumerState<CommuteSection> {
  static const int _maxStops = 8;

  /// The busiest interchange in Bangkok.
  static const String _defaultOrigin = 'asok';

  String? _origin;
  int _stops = 2;

  /// Starts zoomed out to show the whole network. Zooms in on the first selection.
  bool _isZoomedIn = false;

  /// Cities without Asok start at the station with the most homes.
  String _originFor(CityMap map, Map<String, int> homes) {
    if (map.stations.containsKey(_defaultOrigin)) return _defaultOrigin;
    if (homes.isEmpty) return map.stations.keys.first;
    return homes.entries.reduce((best, entry) => entry.value > best.value ? entry : best).key;
  }

  @override
  Widget build(BuildContext context) {
    final deal = ref.watch(homeSearchProvider(widget.cityId).select((filters) => filters.deal));
    final map = ref.watch(cityMapProvider(widget.cityId)).value;
    final homes = ref.watch(homesByStationProvider((cityId: widget.cityId, deal: deal))).value;
    if (map == null || homes == null || !map.hasTrains) return const SizedBox.shrink();

    final origin = _origin ?? _originFor(map, homes);
    final reached = stationsWithin(map.links, origin, _stops);
    final total = reached.keys.fold(0, (total, id) => total + (homes[id] ?? 0));
    void selectStation(String station) => setState(() {
      _origin = station;
      _isZoomedIn = true;
    });

    final controls = _Controls(
      map: map,
      origin: origin,
      stops: _stops,
      farthest: _maxStops,
      total: total,
      deal: deal,
      onOrigin: selectStation,
      onStops: (stops) => setState(() {
        _stops = stops;
        _isZoomedIn = true;
      }),
      onShow: () => context.go(
        RoutePath.searchFor(
          PropertyFilters(cityId: widget.cityId, deal: deal, near: origin, stops: _stops),
        ),
      ),
    );
    final lines = _LineLegend(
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
      isClose: _isZoomedIn,
      onLook: (isClose) => setState(() => _isZoomedIn = isClose),
      onChoose: selectStation,
    );

    return Gutter(
      child: Container(
        padding: EdgeInsets.all(context.responsive(mobile: s20, tablet: s32, desktop: s40)),
        decoration: BoxDecoration(color: kNavy, borderRadius: BorderRadius.circular(kRadiusSheet)),
        child: context.isDesktop
            ? Stack(
                children: [
                  _SplitRow(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    controls: Column(
                      spacing: s24,
                      children: [
                        controls,
                        const Divider(color: kNavyRule),
                        lines,
                      ],
                    ),
                  ),
                  // Match the height of the controls, so the map button lines up with their bottom
                  // edge.
                  Positioned.fill(
                    child: _SplitRow(crossAxisAlignment: CrossAxisAlignment.stretch, map: network),
                  ),
                ],
              )
            : Column(spacing: s24, children: [controls, network, lines]),
      ),
    );
  }
}

/// Two columns that share the same proportions, so the layers of the desktop stack line up.
class _SplitRow extends StatelessWidget {
  const _SplitRow({required this.crossAxisAlignment, this.controls, this.map});

  final CrossAxisAlignment crossAxisAlignment;
  final Widget? controls;
  final Widget? map;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: crossAxisAlignment,
      spacing: s48,
      children: [
        Expanded(flex: 4, child: controls ?? const SizedBox.shrink()),
        Expanded(flex: 7, child: map ?? const SizedBox.shrink()),
      ],
    );
  }
}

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
    final l10n = context.localization;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(l10n.commute_title, color: kAlabaster),
        const SizedBox(height: s12),
        Text(l10n.commute_how, style: context.bodyText.mutedOnNavy),
        const SizedBox(height: s24),
        SelectField<String>(
          label: l10n.commute_from,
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
            Expanded(child: Text(l10n.commute_ride, style: context.smallStrongText.onNavy)),
            Text(l10n.commute_stops(stops), style: context.bodyText.onNavy.tabular),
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
            semanticFormatterCallback: (value) => l10n.commute_stops(value.round()),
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
                deal == Deal.rent ? l10n.homes_to_rent(total) : l10n.homes_to_buy(total),
                style: context.bodyText.onNavy,
              ),
            ),
          ],
        ),
        const SizedBox(height: s20),
        AppButton(
          label: l10n.commute_show,
          look: ButtonLook.bronze,
          isWide: true,
          onPressed: onShow,
        ),
      ],
    );
  }
}

/// Line legend. Tapping a line searches for homes along it.
class _LineLegend extends StatelessWidget {
  const _LineLegend({required this.lines, required this.onChoose});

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
