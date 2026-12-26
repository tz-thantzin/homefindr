import 'package:flutter/material.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../extensions/property_text.dart';
import '../../view_models/property_view_model.dart';
import '../common/page_parts.dart';
import '../common/section_title.dart';

/// Everything known about a home or a project, in two columns where they fit.
class FactPanel extends StatelessWidget {
  const FactPanel({super.key, required this.facts});

  final List<Fact> facts;

  @override
  Widget build(BuildContext context) {
    return Panel(
      padding: const EdgeInsets.symmetric(horizontal: s20, vertical: s8),
      child: EvenGrid(
        columns: context.isMobile ? 1 : 2,
        gap: 0,
        children: [
          for (final (index, (:label, :value)) in facts.indexed)
            Padding(
              padding: context.isMobile
                  ? EdgeInsets.zero
                  : EdgeInsets.only(left: index.isOdd ? s20 : 0, right: index.isEven ? s20 : 0),
              child: _Fact(label: label, value: value),
            ),
        ],
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: s10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: s16,
        children: [
          Expanded(child: Text(label, style: context.bodyText.muted)),
          Expanded(
            child: Text(value, textAlign: TextAlign.end, style: context.strongText.tabular),
          ),
        ],
      ),
    );
  }
}

/// The nearest stations and the nearest shopping center, with how far they are.
class NearbyPlaces extends StatelessWidget {
  const NearbyPlaces({super.key, required this.stations, this.shoppingCenter});

  final List<NearbyPlace> stations;
  final NearbyPlace? shoppingCenter;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final shoppingCenter = this.shoppingCenter;
    if (stations.isEmpty && shoppingCenter == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (stations.isNotEmpty) ...[
          SectionTitle(words.nearest_stations),
          const SizedBox(height: s8),
          for (final station in stations) _Distance(station),
        ],
        if (shoppingCenter != null) ...[
          if (stations.isNotEmpty) const SizedBox(height: s28),
          SectionTitle(words.nearest_shopping_center),
          const SizedBox(height: s8),
          _Distance(shoppingCenter),
        ],
        const SizedBox(height: s12),
        Text(words.straight_line, style: context.smallText.muted),
      ],
    );
  }
}

class _Distance extends StatelessWidget {
  const _Distance(this.place);

  final NearbyPlace place;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: s12),
          child: Row(
            spacing: s16,
            children: [
              Expanded(child: Text(context.nameOf(place.name), style: context.bodyText)),
              Text(
                context.localization.metres_value(place.metres),
                style: context.bodyText.muted.tabular,
              ),
            ],
          ),
        ),
        const Divider(),
      ],
    );
  }
}
